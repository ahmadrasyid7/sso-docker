<?php

/*
 * Mounted over acs-mnscu-php8/metadata/saml20-idp-remote.php by compose.mock-idp.yaml.
 *
 * Loads the real file and only swaps the MnSCU IdP's SSO endpoint and signing
 * certificate for the mock IdP's, so every other SP setting stays as committed.
 */

declare(strict_types=1);

require '/srv/sp-original-metadata/saml20-idp-remote.php';

$mockIdpEntityId = 'https://signon.minnstate.edu/idp/shibboleth';
$mockIdpBase = rtrim(getenv('MOCK_IDP_BASEURL') ?: 'http://mock-idp.rschooltoday.test/simplesaml/', '/');
$mockIdpCert = preg_replace(
    '/-----(BEGIN|END) CERTIFICATE-----|\s+/',
    '',
    (string) @file_get_contents('/srv/mock-idp/cert/mock-idp.crt'),
);

if (!isset($metadata[$mockIdpEntityId])) {
    throw new RuntimeException("Mock IdP: $mockIdpEntityId is no longer in metadata/saml20-idp-remote.php");
}
if ($mockIdpCert === '') {
    throw new RuntimeException('Mock IdP: /srv/mock-idp/cert/mock-idp.crt is missing; start the mock-idp service first');
}

$metadata[$mockIdpEntityId]['name']['en'] = 'Mock MnSCU IdP (local)';
$metadata[$mockIdpEntityId]['SingleSignOnService'] = [
    [
        'Binding' => 'urn:oasis:names:tc:SAML:2.0:bindings:HTTP-Redirect',
        'Location' => $mockIdpBase . '/module.php/saml/idp/singleSignOnService',
    ],
];
$metadata[$mockIdpEntityId]['keys'] = [
    [
        'encryption' => false,
        'signing' => true,
        'type' => 'X509Certificate',
        'X509Certificate' => $mockIdpCert,
    ],
];
