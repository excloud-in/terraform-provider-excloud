---
page_title: "excloud_k8s_cluster Resource"
description: |-
  Manages an Excloud managed Kubernetes cluster.
---

# excloud_k8s_cluster

Manages an Excloud managed Kubernetes cluster.

## Example Usage

```hcl
resource "excloud_k8s_cluster" "prod" {
  name                       = "prod-cluster"
  zone_id                    = 1
  subnet_id                  = 1
  control_plane_instance_type = "m1a.medium"
}
```

## Attributes

Required: `name`, `zone_id`, `subnet_id`, `control_plane_instance_type`.

Optional: `control_plane_image_id`, `root_volume_size_gib`, `allocate_public_ipv4`, `security_group_ids`, `ssh_pubkey`, `delete_protection`.

Computed: `id`, `cluster_id`, `state`, `kubernetes_version`, `etcd_version`, `oidc_url`, `control_plane_count`, `worker_count`, `control_plane_dns_name`, `internal_control_plane_dns_name`, `internal_etcd_dns_name`, `pod_cidrs`, `service_cidrs`, `control_plane_vm_ids`.

Sensitive computed field: `kubeconfig`. The kubeconfig contains cluster-admin credentials and is stored in Terraform state.
