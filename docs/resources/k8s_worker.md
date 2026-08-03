---
page_title: "excloud_k8s_worker Resource"
description: |-
  Manages an Excloud managed Kubernetes worker node.
---

# excloud_k8s_worker

Manages an Excloud managed Kubernetes worker node.

## Example Usage

```hcl
resource "excloud_k8s_cluster" "prod" {
  name                        = "prod-cluster"
  zone_id                     = 1
  subnet_id                   = 1
  control_plane_instance_type = "m1a.medium"
}

resource "excloud_k8s_worker" "default" {
  cluster_id          = excloud_k8s_cluster.prod.cluster_id
  worker_instance_type = "m1a.medium"
}
```

## Attributes

Required: `cluster_id`.

Optional: `worker_name`, `worker_instance_type`, `worker_image_id`, `root_volume_size_gib`, `allocate_public_ipv4`, `security_group_ids`, `ssh_pubkey`, `subnet_id`, `zone_id`, `karpenter_managed`.

Computed: `id`, `worker_node_id`, `worker_vm_id`, `worker_state`, `worker_dns_name`, `ipv4`, `ipv6`, `public_ipv4`, `created_at`, `updated_at`, `joined_at`.
