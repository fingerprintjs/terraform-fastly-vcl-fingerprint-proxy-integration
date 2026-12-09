---
"terraform-fastly-vcl-fingerprint-proxy-integration": major
---

`manage_fastly_dictionary_items` now defaults to `true`, so changes to `proxy_secret`, `integration_path`, `agent_script_download_path` and `get_result_path` are applied. Before, the default ignored every change after the first apply. Dictionary items added outside Terraform are removed on the next apply. To keep the old behaviour, set `manage_fastly_dictionary_items = false`.
