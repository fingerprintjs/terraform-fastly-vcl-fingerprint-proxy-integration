variable "asset_repository_organization_name" {
  type        = string
  default     = "fingerprintjs"
  description = "GitHub organization of the VCL template repository"
}

variable "asset_repository_name" {
  type        = string
  default     = "fastly-vcl-proxy"
  description = "GitHub repository that publishes the VCL template releases"
}

variable "vcl_asset_name" {
  type        = string
  default     = "fingerprint-pro-fastly-vcl-integration.vcl"
  description = "Name of the VCL template asset in the GitHub release"
}

variable "asset_version" {
  type        = string
  default     = "latest"
  nullable    = false
  description = "\"latest\" for the newest v2.x.y release of the VCL template, or a v2.x.y release tag to pin"
}

variable "github_token" {
  type        = string
  default     = null
  sensitive   = true
  description = "Optional GitHub token for listing the release tags"
}
