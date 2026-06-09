---
page_title: "excloud_stream_topic Resource"
description: |-
  Manages an Excloud Stream topic.
---

# excloud_stream_topic

```hcl
resource "excloud_stream_topic" "orders" {
  cluster_id         = excloud_stream_cluster.events.cluster_id
  name               = "orders"
  partitions         = 12
  replication_factor = 3
  retention_ms       = 604800000
  cleanup_policy     = "delete"
}
```
