---
page_title: "excloud_subnet Resource - excloud"
description: |-
  Creates and manages an Excloud compute subnet.
---

# excloud_subnet

Creates and manages an Excloud compute subnet.

## Example Usage

```hcl
resource "excloud_subnet" "private" {
  name                    = "private-subnet"
  zone_id                 = 1
  ipv4_cidr               = "10.1.0.0/24"
  disable_ipv4_public_ip  = true
}
```

`ipv4_cidr` must be a private IPv4 CIDR with a prefix length between `/16` and `/28`.

## Arguments

- `name` - DNS-style subnet name.
- `zone_id` - Compute zone where the subnet is created.
- `ipv4_cidr` - Private IPv4 CIDR block, between `/16` and `/28`.
- `disable_ipv4_public_ip` - Whether public IPv4 allocation is disabled for this subnet.

## Computed Fields

- `id` - Excloud subnet ID.
- `ipv6_cidr` - IPv6 CIDR block assigned by Excloud.

## Import

```bash
terraform import excloud_subnet.private <id>
```
