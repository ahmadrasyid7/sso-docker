<?php

/*
 * Test users for the mock MnSCU IdP (username:password => attributes).
 *
 * rsp-crmnscu reads the user identifier from `resource_id`
 * (urn:oid:0.9.2342.19200300.100.1.1 by default) and redirects to
 * /authentication/credential/login/blankgetSSO/1 when it is missing;
 * the `nouid` user exercises that path.
 */

declare(strict_types=1);

$config = [
    'admin' => [
        'core:AdminPassword',
    ],

    'mock-users' => [
        'exampleauth:UserPass',
        'users' => [
            'student:student' => [
                'urn:oid:0.9.2342.19200300.100.1.1' => ['mock0001'],
                'StartID' => ['mock0001'],
                'FirstName' => ['Mock'],
                'LastName' => ['Student'],
                'Email' => ['mock.student@example.edu'],
                'Level' => ['Student'],
                'Inst' => ['0070'],
            ],
            'staff:staff' => [
                'urn:oid:0.9.2342.19200300.100.1.1' => ['mock0002'],
                'StartID' => ['mock0002'],
                'FirstName' => ['Mock'],
                'LastName' => ['Staff'],
                'Email' => ['mock.staff@example.edu'],
                'Level' => ['Staff'],
                'Inst' => ['0070'],
            ],
            'nouid:nouid' => [
                'StartID' => ['mock0003'],
                'FirstName' => ['Mock'],
                'LastName' => ['NoUid'],
                'Email' => ['mock.nouid@example.edu'],
                'Level' => ['Staff'],
                'Inst' => ['0070'],
            ],
        ],
    ],
];
