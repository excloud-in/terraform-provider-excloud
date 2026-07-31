terraform {
  required_providers {
    excloud = {
      source = "excloud-dev/excloud"
    }
  }
}

provider "excloud" {}

resource "excloud_subnet" "private" {
  name                   = "private-subnet"
  zone_id                = 1
  ipv4_cidr              = "10.1.0.0/16"
  disable_ipv4_public_ip = true
}
