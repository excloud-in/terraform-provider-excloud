---
page_title: "excloud_stream_user Resource"
description: |-
  Manages an Excloud Stream user.
---

# excloud_stream_user

```hcl
resource "excloud_stream_user" "app" {
  cluster_id = excloud_stream_cluster.events.cluster_id
  username   = "app"
}
```

The generated `password` attribute is sensitive and is stored in Terraform state.
