## 3.0.0

### Major Changes

- The module no longer configures the `fastly` provider, so it can be used with `count`, `for_each` and `depends_on`. Configure `provider "fastly"` in your own configuration and remove `fastly_api_token` from the module block. ([15247c7](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/15247c7bb960bd200f019e96e78544d643960f47))
- The module now downloads the VCL template with the `hashicorp/http` provider, so `terraform apply` picks up new template releases. It only uses v2.x.y releases of the template, so a future v3 template is never applied by this major version. `asset_version` accepts `"latest"` or a v2.x.y tag. Replace `download_asset = false` with the new `custom_vcl` variable. The `terraform apply -target` step and the `integrations/github` provider are no longer needed. ([7380b36](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/7380b36141eecbbf44a73688f8d8678f8e5f0a1c))
- The `Main Host` backend connects to `main_host` over TLS and sends `main_host` as the Host header. v1 and v2 sent plain HTTP to port 443 with the integration domain as the Host header, so requests outside `integration_path` got a 503, or looped back into the same service when the origin was behind Fastly. Your origin now needs a valid certificate for `main_host`. If it routes on the Host header or expects another name, set `main_host_hostname`. The next apply updates the `Main Host` backend in place. ([821911a](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/821911a0a387e14fa3535db116dd217e4e319a19))
- `manage_fastly_dictionary_items` now defaults to `true`, so changes to `proxy_secret`, `integration_path`, `agent_script_download_path` and `get_result_path` are applied. Before, the default ignored every change after the first apply. Dictionary items added outside Terraform are removed on the next apply. To keep the old behaviour, set `manage_fastly_dictionary_items = false`. ([2b0c2ca](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/2b0c2caf02075c2e5b88c57f0b1f0764f7ea132d))

### Minor Changes

- Add the `force_destroy` variable. It defaults to `true`, the value the module used before. Set it to `false` to make `terraform destroy` fail before it deletes anything, so the service keeps running with its dictionary items. This doesn't apply when the module block is deleted, see "Removing the integration" in the README. ([c589883](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/c5898833ec75d8ca6cfb3ec80d0910ffdf43b45a))
- Add the optional `github_token` variable. The module sends it when it lists the VCL template releases, so plans don't hit GitHub's limit of 60 unauthenticated requests per hour per IP. ([d4afe7d](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/d4afe7d4765f15778bbbeb1ee6caa0a8d9491e58))
- Add the optional `main_host_hostname` variable. Set it when your origin expects another name than `main_host` for its TLS certificate, SNI and Host header, for example when `main_host` is `origin.yourwebsite.com` but the origin serves `yourwebsite.com`. It defaults to `main_host`. ([41d36b5](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/41d36b5d894c92f74ea53e3876e91d3f1af3583b))
- Add module outputs: `service_id`, `service_name`, `active_version`, `dictionary_id`, `vcl_version`, `integration_domain` and `integration_url`. Add an example that deploys several integrations with `for_each`. ([78a88e5](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/78a88e5464409b82c5da0745977078ec8b657cfc))

### Patch Changes

- Check inputs at plan time and make the error messages clearer:

  - A value with a scheme or path, like `https://metrics.yourwebsite.com`, in `integration_domain` or `main_host` fails before Fastly rejects it.
  - An empty `custom_vcl` fails the plan.
  - The `integration_name` error message mentions dashes.
  - When GitHub rate-limits the template lookup, the error says to set `github_token` or pin `asset_version`.
  - When the destroy guard stops a destroy after you set `force_destroy = true`, the error says to run `terraform apply` first. ([1f2c18d](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/1f2c18d88a6151c1420d2b875ff581345439437a))

## 3.0.0-rc.2

### Patch Changes

- Limit `hashicorp/http` to versions 3.4.0 through 3.6.3 while HashiCorp investigates its CI incident ([HCSEC-2026-64](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-8-2026/78844)). A later release lifts this limit. Until then, `terraform init` fails if another module in your configuration needs a newer `hashicorp/http`. ([39fe7da](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/39fe7da4e3b8a31c2e3ac9b31ec56414a5e5b862))

## 3.0.0-rc.1

### Major Changes

- The `Main Host` backend connects to `main_host` over TLS and sends `main_host` as the Host header. v1 and v2 sent plain HTTP to port 443 with the integration domain as the Host header, so requests outside `integration_path` got a 503, or looped back into the same service when the origin was behind Fastly. Your origin now needs a valid certificate for `main_host`. If it routes on the Host header or expects another name, set `main_host_hostname`. The next apply updates the `Main Host` backend in place. ([821911a](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/821911a0a387e14fa3535db116dd217e4e319a19))
- `manage_fastly_dictionary_items` now defaults to `true`, so changes to `proxy_secret`, `integration_path`, `agent_script_download_path` and `get_result_path` are applied. Before, the default ignored every change after the first apply. Dictionary items added outside Terraform are removed on the next apply. To keep the old behaviour, set `manage_fastly_dictionary_items = false`. ([2b0c2ca](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/2b0c2caf02075c2e5b88c57f0b1f0764f7ea132d))

### Minor Changes

- Add the optional `main_host_hostname` variable. Set it when your origin expects another name than `main_host` for its TLS certificate, SNI and Host header, for example when `main_host` is `origin.yourwebsite.com` but the origin serves `yourwebsite.com`. It defaults to `main_host`. ([41d36b5](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/41d36b5d894c92f74ea53e3876e91d3f1af3583b))

### Patch Changes

- Check inputs at plan time and make the error messages clearer:

  - A value with a scheme or path, like `https://metrics.yourwebsite.com`, in `integration_domain` or `main_host` fails before Fastly rejects it.
  - An empty `custom_vcl` fails the plan.
  - The `integration_name` error message mentions dashes.
  - When GitHub rate-limits the template lookup, the error says to set `github_token` or pin `asset_version`.
  - When the destroy guard stops a destroy after you set `force_destroy = true`, the error says to run `terraform apply` first. ([1f2c18d](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/1f2c18d88a6151c1420d2b875ff581345439437a))

## 3.0.0-rc.0

### Major Changes

- The module no longer configures the `fastly` provider, so it can be used with `count`, `for_each` and `depends_on`. Configure `provider "fastly"` in your own configuration and remove `fastly_api_token` from the module block. ([15247c7](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/15247c7bb960bd200f019e96e78544d643960f47))
- The module now downloads the VCL template with the `hashicorp/http` provider, so `terraform apply` picks up new template releases. It only uses v2.x.y releases of the template, so a future v3 template is never applied by this major version. `asset_version` accepts `"latest"` or a v2.x.y tag. Replace `download_asset = false` with the new `custom_vcl` variable. The `terraform apply -target` step and the `integrations/github` provider are no longer needed. ([7380b36](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/7380b36141eecbbf44a73688f8d8678f8e5f0a1c))

### Minor Changes

- Add the `force_destroy` variable. It defaults to `true`, the value the module used before. Set it to `false` to make `terraform destroy` fail before it deletes anything, so the service keeps running with its dictionary items. This doesn't apply when the module block is deleted, see "Removing the integration" in the README. ([c589883](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/c5898833ec75d8ca6cfb3ec80d0910ffdf43b45a))
- Add the optional `github_token` variable. The module sends it when it lists the VCL template releases, so plans don't hit GitHub's limit of 60 unauthenticated requests per hour per IP. ([d4afe7d](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/d4afe7d4765f15778bbbeb1ee6caa0a8d9491e58))
- Add module outputs: `service_id`, `service_name`, `active_version`, `dictionary_id`, `vcl_version`, `integration_domain` and `integration_url`. Add an example that deploys several integrations with `for_each`. ([78a88e5](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/78a88e5464409b82c5da0745977078ec8b657cfc))

## 2.0.0

### Major Changes

- Introduce Fingerprint Fastly Proxy Integration v2.0 support

  Docs:

  - [Deploy Fastly VCL using Terraform for APIv4](https://docs.fingerprint.com/docs/deploy-fastly-vcl-using-terraform)

  Notice:
  Changes does not break your current deployments. The properties `agent_script_download_path` and `get_result_path` are now optional. ([a19ba11](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/a19ba118abbd1c957e44633512df8417ff14da74))

## 2.0.0-rc.0

### Major Changes

- Introduce Fingerprint Fastly Proxy Integration v2.0 support

  Docs:

  - [Deploy Fastly VCL using Terraform for APIv4](https://docs.fingerprint.com/docs/deploy-fastly-vcl-using-terraform)

  Notice:
  Changes does not break your current deployments. The properties `agent_script_download_path` and `get_result_path` are now optional. ([a19ba11](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/a19ba118abbd1c957e44633512df8417ff14da74))

## 1.0.0 (2025-08-14)

### Features

- add example ([fc79676](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/fc7967654aa3a7b152aec5c3cd7e7d865ea90728))
- add trivy and tflint ([3048b90](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/3048b90e918dfb541cc7ef0ca08f3c1beacb2874))
- add variable manage_fastly_dictionary_items ([e9bf2f7](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/e9bf2f700a8d1013dfbb50ecfeb7040537b3198b))

### Bug Fixes

- change manage_items as manage_entries ([7af2ce6](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/7af2ce6ddb7d27dd075e50c70967a15ee976215c))
- trigger initial release ([3a95e0d](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/3a95e0d1c73c1b5b7d12328a56f9de32d5849edd))

## [1.0.0-rc.3](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/compare/v1.0.0-rc.2...v1.0.0-rc.3) (2025-08-06)

### Bug Fixes

- change manage_items as manage_entries ([7af2ce6](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/7af2ce6ddb7d27dd075e50c70967a15ee976215c))

## [1.0.0-rc.2](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/compare/v1.0.0-rc.1...v1.0.0-rc.2) (2025-08-05)

### Features

- add variable manage_fastly_dictionary_items ([e9bf2f7](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/e9bf2f700a8d1013dfbb50ecfeb7040537b3198b))

## 1.0.0-rc.1 (2025-07-23)

### Features

- add example ([fc79676](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/fc7967654aa3a7b152aec5c3cd7e7d865ea90728))
- add trivy and tflint ([3048b90](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/3048b90e918dfb541cc7ef0ca08f3c1beacb2874))

### Bug Fixes

- trigger initial release ([3a95e0d](https://github.com/fingerprintjs/terraform-fastly-vcl-fingerprint-proxy-integration/commit/3a95e0d1c73c1b5b7d12328a56f9de32d5849edd))
