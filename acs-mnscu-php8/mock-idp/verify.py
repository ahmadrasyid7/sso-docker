#!/usr/bin/env python3
"""End-to-end check of the acs-mnscu-php8 SP against the local mock MnSCU IdP.

Drives the browser flow (SP -> IdP login form -> signed SAMLResponse -> SP ACS)
with only the standard library. *.rschooltoday.test hosts resolve to 127.0.0.1,
so no /etc/hosts entry is needed for this script.

Usage: ./mock-idp/verify.py   (with compose.mock-idp.yaml running)
"""

import base64
import html.parser
import http.cookiejar
import json
import socket
import sys
import urllib.error
import urllib.parse
import urllib.request

SP_CHECK_URL = "http://acs-mnscu.rschooltoday.test/mock-sp-check/"
IDP_ENTITY_ID = "https://signon.minnstate.edu/idp/shibboleth"
RESOURCE_ID = "urn:oid:0.9.2342.19200300.100.1.1"

_getaddrinfo = socket.getaddrinfo


def _resolve_test_hosts(host, *args, **kwargs):
    if isinstance(host, str) and host.endswith(".rschooltoday.test"):
        host = "127.0.0.1"
    return _getaddrinfo(host, *args, **kwargs)


socket.getaddrinfo = _resolve_test_hosts


class FormParser(html.parser.HTMLParser):
    """Collects every <form> action with its named <input> values."""

    def __init__(self):
        super().__init__()
        self.forms = []
        self._current = None

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "form":
            self._current = (attrs.get("action") or "", {})
            self.forms.append(self._current)
        elif tag == "input" and self._current is not None and attrs.get("name"):
            self._current[1].setdefault(attrs["name"], attrs.get("value") or "")

    def handle_endtag(self, tag):
        if tag == "form":
            self._current = None


class Browser:
    def __init__(self):
        self.opener = urllib.request.build_opener(
            urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())
        )

    def request(self, url, data=None):
        body = urllib.parse.urlencode(data).encode() if data is not None else None
        try:
            with self.opener.open(url, body, timeout=30) as resp:
                return resp.status, resp.geturl(), resp.read().decode("utf-8", "replace")
        except urllib.error.HTTPError as err:
            return err.code, err.geturl(), err.read().decode("utf-8", "replace")

    def form(self, page, base_url, field):
        parser = FormParser()
        parser.feed(page)
        for action, fields in parser.forms:
            if field in fields:
                return urllib.parse.urljoin(base_url, action), fields
        raise AssertionError(f"no <form> with a '{field}' field on {base_url}:\n{page[:2000]}")


def idp_login(browser, username, password, query=""):
    """Returns the SAMLResponse auto-POST form (action, fields) issued by the IdP."""
    status, url, page = browser.request(SP_CHECK_URL + query)
    if "mock-idp.rschooltoday.test" not in url:
        raise AssertionError(f"SP did not redirect to the mock IdP (HTTP {status}, {url}):\n{page[:2000]}")
    action, fields = browser.form(page, url, "password")
    fields.update(username=username, password=password)
    status, url, page = browser.request(action, fields)
    action, fields = browser.form(page, url, "SAMLResponse")
    return action, fields


def sp_result(browser, action, fields):
    status, url, page = browser.request(action, fields)
    try:
        return status, json.loads(page)
    except ValueError:
        return status, page


results = []


def check(name, condition, detail=""):
    results.append(condition)
    print(f"{'PASS' if condition else 'FAIL'}  {name}" + (f"\n      {detail}" if detail and not condition else ""))


def test_login(username, password, expect_uid):
    browser = Browser()
    action, fields = idp_login(browser, username, password)
    xml = base64.b64decode(fields["SAMLResponse"]).decode("utf-8", "replace")
    check(f"[{username}] SAMLResponse is posted to the SP ACS",
          action.endswith("/dwcsamlsso/module.php/saml/sp/saml2-acs.php/dwc-mnscu-sp"), action)
    check(f"[{username}] IdP issuer is the MnSCU entityID", IDP_ENTITY_ID in xml)
    print(f"INFO  [{username}] assertion is {'encrypted' if 'EncryptedAssertion' in xml else 'NOT encrypted'}")

    status, data = sp_result(browser, action, fields)
    ok = isinstance(data, dict) and data.get("authenticated") is True
    check(f"[{username}] SP accepted the response and created a session", ok, f"HTTP {status}: {str(data)[:2000]}")
    if not ok:
        return
    check(f"[{username}] SP session IdP is {IDP_ENTITY_ID}", data.get("idp") == IDP_ENTITY_ID, str(data.get("idp")))
    attrs = data.get("attributes", {})
    if expect_uid:
        check(f"[{username}] {RESOURCE_ID} = {expect_uid}", attrs.get(RESOURCE_ID) == [expect_uid], json.dumps(attrs))
    else:
        check(f"[{username}] {RESOURCE_ID} absent (rsp-crmnscu blankgetSSO/1 path)",
              data.get("rsp_crmnscu_resource_id_present") is False, json.dumps(attrs))
    print(json.dumps(data, indent=2))

    status, _, page = browser.request(SP_CHECK_URL + "?logout=1")
    check(f"[{username}] SP logout ends the session", '"authenticated": false' in page, page[:500])


def test_tampered_response():
    browser = Browser()
    action, fields = idp_login(browser, "student", "student", "?forceauthn=1")
    xml = base64.b64decode(fields["SAMLResponse"]).decode()
    if "EncryptedData" in xml:
        start = xml.index("<xenc:CipherValue>", xml.index("EncryptedData")) + len("<xenc:CipherValue>")
        end = xml.index("<", start)
        cipher = bytearray(base64.b64decode(xml[start:end]))
        cipher[len(cipher) // 2] ^= 0xFF
        xml = xml[:start] + base64.b64encode(bytes(cipher)).decode() + xml[end:]
    else:
        xml = xml.replace("mock0001", "evil0001")
    fields["SAMLResponse"] = base64.b64encode(xml.encode()).decode()
    status, data = sp_result(browser, action, fields)
    check("[tampered] SP rejects a modified assertion",
          not (isinstance(data, dict) and data.get("authenticated")), f"HTTP {status}: {str(data)[:500]}")


def main():
    try:
        test_login("student", "student", "mock0001")
        test_login("staff", "staff", "mock0002")
        test_login("nouid", "nouid", None)
        test_tampered_response()
    except (AssertionError, urllib.error.URLError, OSError) as err:
        check("flow completed", False, str(err))
    failed = results.count(False)
    print(f"\n{len(results) - failed} passed, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
