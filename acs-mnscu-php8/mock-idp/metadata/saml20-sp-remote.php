<?php

/*
 * The acs-mnscu-php8 SP (`dwc-mnscu-sp` authsource) as seen by the mock IdP.
 */

declare(strict_types=1);

$spBase = rtrim(getenv('MOCK_SP_BASEURL') ?: 'http://acs-mnscu.rschooltoday.test/dwcsamlsso/', '/');
// The SP certificate is stored in the SP's database ('pdo://acs-mnscu-sp' in its config/authsources.php).
$db = new PDO(
    sprintf('mysql:host=%s;port=%s;dbname=%s', getenv('DB_HOST'), getenv('DB_PORT') ?: '3306', getenv('DB_NAME')),
    getenv('DB_USERNAME') ?: null,
    getenv('DB_PASSWORD') ?: null,
    getenv('DB_SSL_CA') ? [PDO::MYSQL_ATTR_SSL_CA => getenv('DB_SSL_CA')] : [],
);
$query = $db->prepare('SELECT data FROM simpleSAMLphp8_certificates WHERE id = :id');
$query->execute(['id' => 'acs-mnscu-sp']);
$spCertPem = $query->fetchColumn();
if (!is_string($spCertPem)) {
    throw new RuntimeException(
        'Mock IdP: SP certificate acs-mnscu-sp not found in simpleSAMLphp8_certificates, see acs-mnscu-php8 README.md',
    );
}
$spCert = preg_replace('/-----(BEGIN|END) CERTIFICATE-----|\s+/', '', $spCertPem);

$metadata['acs.mnscu.rschooltoday.com'] = [
    'AssertionConsumerService' => [
        [
            'Binding' => 'urn:oasis:names:tc:SAML:2.0:bindings:HTTP-POST',
            'Location' => $spBase . '/module.php/saml/sp/saml2-acs.php/dwc-mnscu-sp',
            'index' => 0,
        ],
    ],
    'keys' => [
        [
            'encryption' => true,
            'signing' => true,
            'type' => 'X509Certificate',
            'X509Certificate' => $spCert,
        ],
    ],

    // Shibboleth encrypts assertions by default; this checks the SP can decrypt
    // them with its own private key. Set MOCK_IDP_ENCRYPT_ASSERTION=0 to disable.
    'assertion.encryption' => getenv('MOCK_IDP_ENCRYPT_ASSERTION') !== '0',
];
