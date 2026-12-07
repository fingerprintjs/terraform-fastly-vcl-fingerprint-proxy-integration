---
"terraform-fastly-vcl-fingerprint-proxy-integration": patch
---

Check `integration_domain`, `main_host` and `custom_vcl` at plan time, so a domain with `https://` or an empty VCL fails before Fastly rejects it. Fix the `integration_name` error message, which didn't mention dashes. Say what to do when GitHub rate-limits the template lookup, and tell you to run `terraform apply` first when the destroy guard stops a destroy. Mark the secrets in the minimal example as sensitive.
