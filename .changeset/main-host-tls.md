---
"terraform-fastly-vcl-fingerprint-proxy-integration": patch
---

Connect to `main_host` over TLS and send it as the Host header. Before, requests outside `integration_path` got a 503: Fastly sent plain HTTP to port 443, or looped back into the same service when the origin was behind Fastly. The next apply updates the `Main Host` backend in place.
