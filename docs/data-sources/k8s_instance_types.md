---
page_title: "excloud_k8s_instance_types Data Source"
description: |-
  Lists available instance types for Excloud managed Kubernetes.
---

# excloud_k8s_instance_types

Lists available instance types for Excloud managed Kubernetes.

## Example Usage

```hcl
data "excloud_k8s_instance_types" "all" {}

output "instance_types" {
  value = [for t in data.excloud_k8s_instance_types.all.instance_types : t.name if t.provisionable]
}
```

## Attributes

Computed: `instance_types` — list of objects with `name`, `class`, `cpu`, `memory`, `disk`, `max_interfaces`, `provisionable`, `on_demand_price_inr_per_hour`.
