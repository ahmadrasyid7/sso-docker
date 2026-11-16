<?php

/*
 * The mock IdP reuses the production MnSCU IdP entityID, so the SP's
 * `dwc-mnscu-sp` authsource (config/authsources.php) is exercised unchanged.
 */

declare(strict_types=1);

$metadata['https://signon.minnstate.edu/idp/shibboleth'] = [
    'host' => '__DEFAULT__',

    // Generated on first start of the mock-idp container (see compose.mock-idp.yaml).
    'privatekey' => 'mock-idp.key',
    'certificate' => 'mock-idp.crt',

    'auth' => 'mock-users',

    'attributes.NameFormat' => 'urn:oasis:names:tc:SAML:2.0:attrname-format:uri',
];
