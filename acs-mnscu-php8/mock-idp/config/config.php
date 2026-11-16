<?php

/*
 * SimpleSAMLphp configuration for the LOCAL-ONLY mock MnSCU IdP.
 *
 * Runs the acs-mnscu-php8 SimpleSAMLphp code base with
 * SIMPLESAMLPHP_CONFIG_DIR pointing here, so no file in that repository changes.
 */

declare(strict_types=1);

$config = [
    'baseurlpath' => getenv('MOCK_IDP_BASEURL') ?: 'http://mock-idp.rschooltoday.test/simplesaml/',
    'certdir' => '/srv/mock-idp/cert/',
    'metadatadir' => '/srv/mock-idp/metadata/',
    'tempdir' => '/tmp/simplesaml-mock-idp',

    'technicalcontact_name' => 'SSO Devs',
    'technicalcontact_email' => 'sso-devs@dwebsite.com',
    'timezone' => 'America/Chicago',

    // Not secrets: this IdP only exists on developer machines.
    'secretsalt' => 'mock-idp-local-only-salt-c4f1e2d9a7b3',
    'auth.adminpassword' => 'mock-admin',

    'showerrors' => true,
    'errorreporting' => false,
    'debug' => [
        'saml' => true,
        'backtraces' => true,
        'validatexml' => false,
    ],
    'logging.level' => SimpleSAML\Logger::DEBUG,
    'logging.handler' => 'errorlog',

    'enable.saml20-idp' => true,

    'module.enable' => [
        'core' => true,
        'admin' => true,
        'saml' => true,
        'exampleauth' => true,
    ],

    'store.type' => 'phpsession',
    'session.cookie.name' => 'MockIdPSessionID',
    'session.phpsession.cookiename' => 'MockIdPPHPSESSID',
    'session.authtoken.cookiename' => 'MockIdPAuthToken',
    'session.cookie.secure' => false,
    'session.cookie.samesite' => 'Lax',
];
