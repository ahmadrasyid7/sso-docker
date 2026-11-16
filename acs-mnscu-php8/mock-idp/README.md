# Mock MnSCU IdP for acs-mnscu-php8

A local-only SAML 2.0 IdP for verifying the `dwc-mnscu-sp` service provider in
[`acs-mnscu-php8`](../../../acs-mnscu-php8) end to end, without access to the
real `signon.minnstate.edu` Shibboleth IdP.

No file in `acs-mnscu-php8` is changed:

- The mock is a second php-fpm container that runs the same SimpleSAMLphp code
  with `SIMPLESAMLPHP_CONFIG_DIR=/srv/mock-idp/config`.
- It uses the production IdP entityID (`https://signon.minnstate.edu/idp/shibboleth`),
  so the SP's committed `config/authsources.php` is used as-is.
- In the SP container only, `metadata/saml20-idp-remote.php` is replaced by
  [`sp/saml20-idp-remote.php`](sp/saml20-idp-remote.php). It loads the real file and
  swaps in just the mock's SSO URL and signing certificate.
- Assertions are signed with a self-signed key that the mock generates on first
  start in `cert/` (git-ignored). They are also encrypted to the SP's certificate
  (`acs-mnscu-sp` in the SP's `simpleSAMLphp8_certificates` table), as Shibboleth
  does by default.

## Run

The SP certificate and private key must be in the database first (see
[`acs-mnscu-php8` README](../../../acs-mnscu-php8/README.md#sp-certificate-and-private-key)):

```sh
docker compose exec -T db mysql -uroot -psecret <DB_NAME> < acs-mnscu-sp-certificates.sql
```

Then:
```sh
cd sso-docker/acs-mnscu-php8
docker compose -f compose.yaml -f compose.mock-idp.yaml up -d --build
./mock-idp/verify.py
```

`verify.py` uses only the Python 3 standard library. It drives the full browser flow:
SP → IdP login form → SAMLResponse → SP ACS. Then it checks the SP session, the
attributes `rsp-crmnscu` relies on, logout, and that a tampered assertion is rejected.

To verify plain signed (unencrypted) assertions:

```sh
MOCK_IDP_ENCRYPT_ASSERTION=0 docker compose -f compose.yaml -f compose.mock-idp.yaml up -d mock-idp
```

Run `docker compose up -d` without the override to go back to the real IdP.

## In a browser

Add `127.0.0.1 mock-idp.rschooltoday.test` to `/etc/hosts`, then open
<http://acs-mnscu.rschooltoday.test/mock-sp-check/>. This page signs in through
`dwc-mnscu-sp` the same way `rsp-crmnscu` does and prints what the SP received.

- `?forceauthn=1` shows the IdP login form again.
- `?logout=1` ends the SP session.

The mock IdP admin page is <http://mock-idp.rschooltoday.test/simplesaml/admin/>
(password `mock-admin`).

| Username / password | `urn:oid:0.9.2342.19200300.100.1.1` | Notes |
|---|---|---|
| `student` / `student` | `mock0001` | `Level` = `Student` |
| `staff` / `staff` | `mock0002` | `Level` = `Staff` |
| `nouid` / `nouid` | – | Missing uid. `rsp-crmnscu` sends this user to `blankgetSSO/1` |

Each user also has `StartID`, `FirstName`, `LastName`, `Email`, `Level` and `Inst`.
Edit [`config/authsources.php`](config/authsources.php) to add users or attributes.

Over plain `http://` the SP sets its session cookie without `SameSite=None` (browsers
reject `SameSite=None` without `Secure`), so browser logins work locally.
