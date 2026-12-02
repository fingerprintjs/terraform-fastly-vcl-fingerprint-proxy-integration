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
