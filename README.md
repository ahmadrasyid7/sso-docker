# sso-docker

Simple docker config to run sso projects.
- `idp`: [nginx-idp.conf](idp/nginx-idp.conf) serves the React entry points at `/`, `/admin/`, and `/docs`, with bundles under `/app-assets/`.
  Symfony handles `/_next/`, SimpleSAMLphp handles `/samlidp`, and remaining requests use the legacy public root.
- `acs-mnscu-php8`: see [mock-idp/README.md](acs-mnscu-php8/mock-idp/README.md) to verify the SP against a local mock MnSCU IdP.
- `rsp-crmnscu-acs-mnscu`: runs `rsp-crmnscu` and `acs-mnscu-php8` behind one nginx with a shared SSO session store, see [its README](rsp-crmnscu-acs-mnscu/README.md).
