terraform {
  required_providers {
    excloud = {
      source = "excloud-dev/excloud"
    }
  }
}

provider "excloud" {}

resource "excloud_stream_cluster" "events" {
  name                 = "events-prod"
  zone_id              = 1
  subnet_id            = 1
  instance_type        = "m1a.medium"
  root_volume_size_gib = 100

  allowed_cidrs = ["0.0.0.0/0"]
}

resource "excloud_stream_topic" "orders" {
  cluster_id         = excloud_stream_cluster.events.cluster_id
  name               = "orders"
  partitions         = 12
  replication_factor = 3
  retention_ms       = 604800000
  cleanup_policy     = "delete"
}

resource "excloud_stream_user" "app" {
  cluster_id = excloud_stream_cluster.events.cluster_id
  username   = "app"
}

resource "excloud_stream_acl" "app_orders_read" {
  cluster_id      = excloud_stream_cluster.events.cluster_id
  principal       = "User:${excloud_stream_user.app.username}"
  resource_type   = "TOPIC"
  resource_name   = excloud_stream_topic.orders.name
  pattern_type    = "LITERAL"
  operation       = "READ"
  permission_type = "ALLOW"
  host            = "*"
}
