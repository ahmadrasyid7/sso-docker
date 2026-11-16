<?php

/*
 * LOCAL-ONLY page served at http://acs-mnscu.rschooltoday.test/mock-sp-check/
 * by compose.mock-idp.yaml. Signs in through the `dwc-mnscu-sp` authsource the
 * same way rsp-crmnscu does and prints what the SP received.
 *
 *   ?forceauthn=1  ask the IdP to show the login form again
 *   ?logout=1      end the SP session
 */

declare(strict_types=1);

require_once '/srv/acs-mnscu-php8/public/_include.php';

$resourceId = 'urn:oid:0.9.2342.19200300.100.1.1';
$selfBase = (new \SimpleSAML\Utils\HTTP())->getSelfURLHost() . '/mock-sp-check/';

$as = new \SimpleSAML\Auth\Simple('dwc-mnscu-sp');

if (isset($_GET['logout'])) {
    $as->logout($selfBase . '?loggedout=1');
}

if (isset($_GET['loggedout'])) {
    header('Content-Type: application/json');
    echo json_encode(['authenticated' => $as->isAuthenticated()], JSON_PRETTY_PRINT), "\n";
    exit;
}

$as->requireAuth([
    'ReturnTo' => $selfBase,
    'ForceAuthn' => isset($_GET['forceauthn']),
]);

$attributes = $as->getAttributes();
$nameId = $as->getAuthData('saml:sp:NameID');

header('Content-Type: application/json');
echo json_encode([
    'authenticated' => $as->isAuthenticated(),
    'authsource' => 'dwc-mnscu-sp',
    'idp' => $as->getAuthData('saml:sp:IdP'),
    'nameid' => is_object($nameId) ? ['value' => $nameId->getValue(), 'format' => $nameId->getFormat()] : $nameId,
    'session_index' => $as->getAuthData('saml:sp:SessionIndex'),
    'rsp_crmnscu_resource_id_present' => array_key_exists($resourceId, $attributes),
    'attributes' => $attributes,
], JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES), "\n";
