---
page_title: "excloud_stream_acl Resource"
description: |-
  Manages an Excloud Stream ACL.
---

# excloud_stream_acl

```hcl
resource "excloud_stream_acl" "app_orders_read" {
  cluster_id      = excloud_stream_cluster.events.cluster_id
  principal       = "User:app"
  resource_type   = "TOPIC"
  resource_name   = excloud_stream_topic.orders.name
  pattern_type    = "LITERAL"
  operation       = "READ"
  permission_type = "ALLOW"
  host            = "*"
}
```
