---
"terraform-fastly-vcl-fingerprint-proxy-integration": major
---

The `Main Host` backend connects to `main_host` over TLS and sends `main_host` as the Host header. v1 and v2 sent plain HTTP to port 443 with the integration domain as the Host header, so requests outside `integration_path` got a 503, or looped back into the same service when the origin was behind Fastly. Your origin now needs a valid certificate for `main_host`. If it routes on the Host header or expects another name, set `main_host_hostname`. The next apply updates the `Main Host` backend in place.
