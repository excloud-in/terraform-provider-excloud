---
page_title: "excloud_stream_cluster Resource"
description: |-
  Manages an Excloud Stream (Kafka) cluster.
---

# excloud_stream_cluster

Manages an Excloud Stream (Kafka) cluster.

## Example Usage

```hcl
resource "excloud_stream_cluster" "events" {
  name                 = "events-prod"
  zone_id              = 1
  subnet_id            = 1
  instance_type        = "m1a.medium"
  root_volume_size_gib = 100

  allowed_cidrs = ["0.0.0.0/0"]
}
```

## Attributes

Required: `name`, `zone_id`, `subnet_id`, `instance_type`, `root_volume_size_gib`.

Optional: `allowed_cidrs`, `baseline_iops`, `baseline_throughput_mbps`, `security_group_ids`, `ssh_pubkey`.

Computed: `id`, `cluster_id`, `state`, `bootstrap_dns_name`, `bootstrap_servers`, `public_bootstrap_endpoint`, `admin_username`, `admin_password`.
