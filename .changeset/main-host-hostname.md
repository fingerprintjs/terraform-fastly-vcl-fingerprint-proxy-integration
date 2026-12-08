---
"terraform-fastly-vcl-fingerprint-proxy-integration": minor
---

Add the optional `main_host_hostname` variable. Set it when your origin expects another name than `main_host` for its TLS certificate, SNI and Host header, for example when `main_host` is `origin.yourwebsite.com` but the origin serves `yourwebsite.com`. It defaults to `main_host`.
