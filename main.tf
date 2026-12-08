terraform {
  required_version = ">= 1.5"

  required_providers {
    fastly = {
      source  = "fastly/fastly"
      version = ">= 7.0.0"
    }
  }
}

locals {
  use_custom_vcl = var.custom_vcl != null
  # The name the origin expects for its certificate, SNI and Host header
  main_host_hostname = coalesce(var.main_host_hostname, var.main_host)
  # Read from the service, so outputs built from it wait for the service
  service_domain = one(fastly_service_vcl.fingerprint_integration.domain).name
  selected_dictionary = {
    for d in fastly_service_vcl.fingerprint_integration.dictionary : d.name => d
    }[
    var.dictionary_name
  ]
}

module "vcl_asset" {
  count                              = local.use_custom_vcl ? 0 : 1
  source                             = "./modules/download_asset"
  asset_repository_name              = var.asset_repository_name
  asset_repository_organization_name = var.asset_repository_organization_name
  vcl_asset_name                     = var.vcl_asset_name
  asset_version                      = var.asset_version
  github_token                       = var.github_token
}

resource "fastly_service_vcl" "fingerprint_integration" {
  name = var.integration_name

  domain {
    name = var.integration_domain
  }

  # Requests outside integration_path go to your origin over TLS. The Host header is always set, so a
  # Fastly-hosted origin doesn't route the request back into this service
  backend {
    address           = var.main_host
    name              = "Main Host"
    port              = 443
    use_ssl           = true
    ssl_cert_hostname = local.main_host_hostname
    ssl_sni_hostname  = local.main_host_hostname
    override_host     = local.main_host_hostname
  }

  dictionary {
    name = var.dictionary_name
  }

  vcl {
    name    = var.vcl_asset_name
    content = local.use_custom_vcl ? var.custom_vcl.content : module.vcl_asset[0].content
    main    = true
  }

  force_destroy = var.force_destroy
}

resource "fastly_service_dictionary_items" "fingerprint_integration_dictionary_items" {
  service_id    = fastly_service_vcl.fingerprint_integration.id
  dictionary_id = local.selected_dictionary.dictionary_id
  manage_items  = var.manage_fastly_dictionary_items
  items = {
    for k, v in {
      PROXY_SECRET               = var.proxy_secret
      INTEGRATION_PATH           = var.integration_path
      AGENT_SCRIPT_DOWNLOAD_PATH = var.agent_script_download_path
      GET_RESULT_PATH            = var.get_result_path
    } : k => v if v != null
  }
}

# Terraform deletes the dictionary items before the service. With force_destroy = false, Fastly then refuses to
# delete the active service, which would leave it running without its config. This guard is deleted first and
# fails instead, so nothing is deleted. It doesn't run when the module block is deleted, see "Removing the integration"
# in the README.
resource "terraform_data" "destroy_guard" {
  input = var.force_destroy

  provisioner "local-exec" {
    when    = destroy
    command = self.input ? "exit 0" : "echo 'force_destroy is false, so the Fastly service and its dictionary items are kept. If you set force_destroy = true, run terraform apply first.' >&2 && exit 1"
  }

  depends_on = [fastly_service_dictionary_items.fingerprint_integration_dictionary_items]
}
