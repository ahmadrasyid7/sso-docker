# sso-docker

Simple docker config to run sso projects.
- `acs-mnscu-php8`: see [mock-idp/README.md](acs-mnscu-php8/mock-idp/README.md) to verify the SP against a local mock MnSCU IdP.
- `rsp-crmnscu-acs-mnscu`: runs `rsp-crmnscu` and `acs-mnscu-php8` behind one nginx with a shared SSO session store, see [its README](rsp-crmnscu-acs-mnscu/README.md).
