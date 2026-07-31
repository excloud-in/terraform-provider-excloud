---
page_title: "excloud_k8s_clusters Data Source"
description: |-
  Lists all Excloud managed Kubernetes clusters.
---

# excloud_k8s_clusters

Lists all Excloud managed Kubernetes clusters.

## Example Usage

```hcl
data "excloud_k8s_clusters" "all" {}

output "cluster_names" {
  value = [for c in data.excloud_k8s_clusters.all.clusters : c.name]
}
```

## Attributes

Computed: `clusters` — list of objects with `cluster_id`, `name`, `state`, `kubernetes_version`, `etcd_version`, `oidc_url`, `control_plane_count`, `worker_count`, `control_plane_dns_name`, `internal_control_plane_dns_name`, `internal_etcd_dns_name`, `delete_protection`.
