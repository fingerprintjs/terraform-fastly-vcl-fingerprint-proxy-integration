---
"terraform-fastly-vcl-fingerprint-proxy-integration": patch
---

Check inputs at plan time and make the error messages clearer:

- A value with a scheme or path, like `https://metrics.yourwebsite.com`, in `integration_domain` or `main_host` fails before Fastly rejects it.
- An empty `custom_vcl` fails the plan.
- The `integration_name` error message mentions dashes.
- When GitHub rate-limits the template lookup, the error says to set `github_token` or pin `asset_version`.
- When the destroy guard stops a destroy after you set `force_destroy = true`, the error says to run `terraform apply` first.
