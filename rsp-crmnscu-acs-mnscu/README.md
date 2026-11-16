# rsp-crmnscu + acs-mnscu-php8

Runs [`rsp-crmnscu`](../../../rsp-crmnscu) and [`acs-mnscu-php8`](../../../acs-mnscu-php8)
together behind one nginx, so the two apps can share SimpleSAMLphp SSO sessions the way
they do in production.

| Service | Purpose |
| --- | --- |
| `nginx` | One server: `rsp-local.rschooltoday.test` (default) on HTTP 80 and HTTPS 443; `acs-mnscu.rschooltoday.test` on HTTP 80 |
| `rsp-php-fpm` | Built from [`../rsp-crmnscu/Dockerfile`](../rsp-crmnscu/Dockerfile) (PHP 8.3) |
| `acs-php-fpm` | Built from [`../acs-mnscu-php8/Dockerfile`](../acs-mnscu-php8/Dockerfile) (PHP 8.3) |
| `db` | One MySQL 8.4.13 for both apps |
| `mongo` | Only used when a tenant config sets `logs.mongo = true` |
| `certs` | Creates a self-signed certificate for both hosts on first start |

## Shared SSO session store

`rsp-crmnscu` uses SimpleSAMLphp as a library, but the SAML endpoints live on
acs-mnscu (`SAML_BASEURLPATH`). The two apps share sessions through the SimpleSAMLphp
SQL store, so this stack wires them up like this:

- Both use database `acs_mnscu_db` and the `simpleSAMLphp8` table prefix.
- The store HMACs its keys with `secretsalt`. acs-mnscu hard-codes the salt in
  `config/config.php`. [`rsp-entrypoint.sh`](rsp-entrypoint.sh) reads it from there and
  exports it as `SSP_SECRETSALT` for rsp-crmnscu, so the salt isn't copied into this repo.
- acs-mnscu connects over TLS. It uses the MySQL-generated `ca.pem` and the
  `MySQL_Server_8.4.13_Auto_Generated_Server_Certificate` host alias.
- rsp-crmnscu connects without TLS, so `require_secure_transport` is off. MySQL runs
  without `ONLY_FULL_GROUP_BY`, because legacy rsp-crmnscu queries need it.
- The ACS web endpoint uses HTTP (no HTTPS listener). `SAML_BASEURLPATH` is
  `http://acs-mnscu.rschooltoday.test/dwcsamlsso/` for both apps.

## Run

Add the hosts to `/etc/hosts`:

```text
127.0.0.1 rsp-local.rschooltoday.test acs-mnscu.rschooltoday.test
```

Stop the standalone `rsp-crmnscu` / `acs-mnscu-php8` stacks first, because they use the
same host ports. Then:

```sh
cd sso-docker/rsp-crmnscu-acs-mnscu
docker compose up -d --build
```

To use other host ports, set `HTTP_PORT`, `HTTPS_PORT`, `MYSQL_PORT` and `MONGO_PORT`.
For example: `HTTP_PORT=8080 HTTPS_PORT=8443 docker compose up -d`.

The rsp-crmnscu `/sso` route redirects to HTTPS. The certificate is self-signed, so
accept the browser warning, or trust the certificate from the `cert-data` volume.
The ACS endpoint is available only over HTTP.

## Data

The `db-data` volume starts empty except for `acs_mnscu_db`. rsp-crmnscu uses its own
database, `rsp_local_db`; acs-mnscu uses `acs_mnscu_db`, which also holds the shared
SimpleSAMLphp session tables.

rsp-crmnscu reads its tenant from `clients/local/<full host>/config.ini`, because
`application/config.ini` sets `subdomain=false`. If that folder doesn't exist, it falls
back to `clients/local/default/`. `rsp-local.rschooltoday.test` has no folder of its own,
so it uses the `default` tenant. That tenant's `client.site_url` must be
`http://rsp-local.rschooltoday.test`; otherwise rsp-crmnscu returns `421 Unknown host`.

To copy `rsp_local_db` from the standalone [`rsp-crmnscu`](../rsp-crmnscu) stack's volume,
stop that stack first. Then run:

```sh
docker run -d --name rsp-src-db -v rsp-crmnscu_db-data:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=secret mysql:8.4
# wait until `docker exec rsp-src-db mysqladmin -uroot -psecret ping` succeeds
docker exec rsp-src-db mysqldump -uroot -psecret --single-transaction --quick --routines \
  --triggers --events --no-tablespaces --hex-blob --default-character-set=utf8mb4 \
  --databases rsp_local_db \
  | docker compose exec -T db mysql -uroot -psecret --default-character-set=utf8mb4
docker rm -f rsp-src-db
```

Or import a SQL dump:

```sh
docker compose exec -T db mysql -uroot -psecret -e 'CREATE DATABASE IF NOT EXISTS rsp_local_db'
docker compose exec -T db mysql -uroot -psecret rsp_local_db < dump.sql
```
