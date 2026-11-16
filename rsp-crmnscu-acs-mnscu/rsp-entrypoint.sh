#!/bin/sh
# The SimpleSAMLphp SQL store HMACs its keys with secretsalt, so rsp-crmnscu can only
# share SSO sessions with acs-mnscu when both use the same salt. acs-mnscu hard-codes it
# in config/config.php; read it from there instead of duplicating it in this repo.
salt=$(php -d xdebug.mode=off -r '
    $src = @file_get_contents("/srv/acs-mnscu-php8/config/config.php");
    if ($src !== false && preg_match("/[\x27\"]secretsalt[\x27\"]\s*=>\s*[\x27\"]([^\x27\"]+)[\x27\"]/", $src, $m)) {
        echo $m[1];
    }
')

if [ -n "$salt" ]; then
    export SSP_SECRETSALT="$salt"
else
    echo "rsp-entrypoint: secretsalt not found in acs-mnscu-php8/config/config.php; SSO sessions will not be shared" >&2
fi

exec docker-php-entrypoint "$@"
