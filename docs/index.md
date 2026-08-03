---
page_title: "Excloud Provider"
description: |-
  Terraform provider for Excloud compute, storage, networking, object-storage, DNS, IAM, Stream, Email, Secrets, and managed Kubernetes resources.
---

# Excloud Provider

The Excloud provider manages Excloud infrastructure through the Excloud APIs. It currently supports compute instances, subnets, block volumes, snapshots, public IPv4s, security groups, SSH keys, DNS zones, S3-compatible buckets, IAM API keys, service accounts and policies, Stream (Kafka) clusters/topics/users/ACLs, Email sender domains/templates/SMTP credentials, write-only Secrets, and managed Kubernetes clusters/workers.

## Example Usage

```hcl
terraform {
  required_providers {
    excloud = {
      source  = "excloud-dev/excloud"
      version = "0.10.0"
    }
  }
}

provider "excloud" {
  # Optional. If omitted, the provider uses environment variables or
  # ~/.exc/config from `exc login` / the selected exc account and org.
  # api_key = var.excloud_api_key
  # org_id  = var.excloud_org_id
}
```

For local development only, `.env` loading can be enabled explicitly:

```hcl
provider "excloud" {
  load_dotenv = true
}
```

## Authentication

The provider uses the same resolved credentials for every resource and data source, including compute, buckets, DNS, IAM, Stream, and Email. Resolution order is:

1. Explicit provider attributes.
2. Environment variables.
3. `~/.exc/config`, as written by the `exc` CLI. When this fallback is used, the provider reads `default_acc`, `default_org`, that account's `id_token`, and that org's `access_token`.

Supported attributes and corresponding environment variables:

- `api_key` / `API_KEY` / `EXCLOUD_API_KEY` / `EXCLOUD_ACCESS_TOKEN` / `ACCESS_TOKEN` / selected `~/.exc/config` org access token
- `id_token` / `ID_TOKEN` / `EXCLOUD_ID_TOKEN` / selected `~/.exc/config` account ID token
- `account_id` / `ACCOUNT_ID` / `EXCLOUD_ACCOUNT_ID` / `~/.exc/config` `default_acc`
- `org_id` / `ORG_ID` / `EXCLOUD_ORG_ID` / `~/.exc/config` `default_org`
- `compute_base_url` / `EXCLOUD_COMPUTE_BASE_URL`
- `buckets_base_url` / `EXCLOUD_BUCKETS_BASE_URL`
- `iam_base_url` / `EXCLOUD_IAM_BASE_URL`
- `dns_base_url` / `EXCLOUD_DNS_BASE_URL`
- `stream_base_url` / `EXCLOUD_STREAM_BASE_URL` (defaults to `https://stream.excloud.dev`)
- `email_base_url` / `EXCLOUD_EMAIL_BASE_URL` (defaults to `https://email.excloud.dev`)
- `secrets_base_url` / `EXCLOUD_SECRETS_BASE_URL` (defaults to `https://secrets.excloud.dev`)
- `k8s_base_url` / `EXCLOUD_K8S_BASE_URL` (defaults to the K8s SDK endpoint)

## Available Resources

- `excloud_compute_instance`
- `excloud_volume`
- `excloud_snapshot`
- `excloud_public_ipv4`
- `excloud_volume_attachment`
- `excloud_security_group`
- `excloud_security_group_rule`
- `excloud_security_group_binding`
- `excloud_subnet`
- `excloud_ssh_key`
- `excloud_bucket`
- `excloud_bucket_access_key`
- `excloud_dns_zone`
- `excloud_dns_record`
- `excloud_iam_api_key`
- `excloud_iam_service_account`
- `excloud_iam_policy`
- `excloud_iam_policy_binding`
- `excloud_stream_cluster`
- `excloud_stream_topic`
- `excloud_stream_user`
- `excloud_stream_acl`
- `excloud_email_domain`
- `excloud_email_template`
- `excloud_email_smtp_credential`
- `excloud_email_configuration_set`
- `excloud_email_suppression`
- `excloud_secret`
- `excloud_k8s_cluster`
- `excloud_k8s_worker`

## Available Data Sources

- `excloud_compute_images`
- `excloud_instance_types`
- `excloud_subnets`
- `excloud_snapshots`
- `excloud_buckets`
- `excloud_bucket_usage`
- `excloud_dns_zones`
- `excloud_iam_service_accounts`
- `excloud_iam_policies`
- `excloud_iam_policy_bindings`
- `excloud_k8s_clusters`
- `excloud_k8s_instance_types`
- `excloud_k8s_kubeconfig`

## Safety

Some resources create billable infrastructure, including compute instances, volumes, snapshots, public IPv4 reservations, object-storage buckets, and managed Kubernetes clusters. IAM policy bindings can grant access to Excloud resources. Review plans carefully before applying. Sensitive values such as bucket access keys, IAM API-key tokens, secret values, and Kubernetes kubeconfigs are stored in Terraform state. `Sensitive` only redacts Terraform UI output; it does not encrypt state. Use a protected state backend. Secret refresh never calls the Secrets reveal endpoint, so imported secrets cannot recover their value.
