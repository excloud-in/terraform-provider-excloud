terraform {
  required_providers {
    excloud = {
      source = "excloud-dev/excloud"
    }
  }
}

variable "secret_value" {
  type      = string
  sensitive = true
}

provider "excloud" {}

resource "excloud_secret" "example" {
  path        = "/example/application-token"
  value       = var.secret_value
  labels_json = jsonencode({ environment = "example" })
}
