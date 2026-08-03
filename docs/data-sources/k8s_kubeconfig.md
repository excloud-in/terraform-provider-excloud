---
page_title: "excloud_k8s_kubeconfig Data Source"
description: |-
  Retrieves the kubeconfig for an Excloud managed Kubernetes cluster.
---

# excloud_k8s_kubeconfig

Retrieves the kubeconfig for an Excloud managed Kubernetes cluster. The value is sensitive and should be handled as a credential.

## Example Usage

```hcl
data "excloud_k8s_kubeconfig" "cluster" {
  cluster_id = excloud_k8s_cluster.example.cluster_id
}

output "kubeconfig" {
  value     = data.excloud_k8s_kubeconfig.cluster.kubeconfig
  sensitive = true
}
```

## Attributes

Required: `cluster_id`.

Computed Sensitive: `kubeconfig` — the cluster kubeconfig YAML.
