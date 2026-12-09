# Offline tests for the module's input checks and defaults. Run with `terraform test` in the repository root (Terraform >= 1.7).

mock_provider "fastly" {
  mock_resource "fastly_service_vcl" {
    defaults = {
      dictionary = [{ name = "fingerprint_config", dictionary_id = "DICTIONARY_ID", force_destroy = false, write_only = false }]
    }
  }
}

override_module {
  target = module.vcl_asset
  outputs = {
    content = "sub vcl_recv { }"
    version = "v2.1.2"
  }
}

variables {
  integration_domain = "metrics.example.com"
  integration_path   = "fp-path"
  main_host          = "origin.example.com"
  proxy_secret       = "abc123"
}

run "valid_input_plans" {
  command = plan
}

run "main_host_backend_uses_tls" {
  command = plan
  assert {
    condition     = alltrue([for b in fastly_service_vcl.fingerprint_integration.backend : b.use_ssl && b.ssl_cert_hostname == "origin.example.com" && b.ssl_sni_hostname == "origin.example.com" && b.override_host == "origin.example.com"])
    error_message = "the Main Host backend should use TLS with main_host as Host, SNI and certificate name"
  }
}

run "main_host_hostname_overrides_tls_and_host" {
  command = plan
  variables {
    main_host          = "internal.example.com"
    main_host_hostname = "example.com"
  }
  assert {
    condition     = alltrue([for b in fastly_service_vcl.fingerprint_integration.backend : b.address == "internal.example.com" && b.ssl_cert_hostname == "example.com" && b.ssl_sni_hostname == "example.com" && b.override_host == "example.com"])
    error_message = "main_host_hostname should set the Host, SNI and certificate name, and main_host the address"
  }
}

run "dictionary_items_are_managed_by_default" {
  command = plan
  assert {
    condition     = fastly_service_dictionary_items.fingerprint_integration_dictionary_items.manage_items == true
    error_message = "manage_items should default to true"
  }
}

run "main_host_wildcard_is_rejected" {
  command = plan
  variables {
    main_host = "*.example.com"
  }
  expect_failures = [var.main_host]
}

run "main_host_with_scheme_is_rejected" {
  command = plan
  variables {
    main_host = "https://origin.example.com"
  }
  expect_failures = [var.main_host]
}

run "domain_with_scheme_is_rejected" {
  command = plan
  variables {
    integration_domain = "https://metrics.example.com"
  }
  expect_failures = [var.integration_domain]
}

run "empty_custom_vcl_is_rejected" {
  command = plan
  variables {
    custom_vcl = { content = "  " }
  }
  expect_failures = [var.custom_vcl]
}

run "integration_name_accepts_dashes" {
  command = plan
  variables {
    integration_name = "fp-proxy_1"
  }
}

run "main_host_hostname_with_scheme_is_rejected" {
  command = plan
  variables {
    main_host_hostname = "https://example.com"
  }
  expect_failures = [var.main_host_hostname]
}
