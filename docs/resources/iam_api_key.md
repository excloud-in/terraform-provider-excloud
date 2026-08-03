---
page_title: "excloud_iam_api_key Resource - excloud"
description: |-
  Creates and manages an Excloud IAM API key.
---

# excloud_iam_api_key

Creates an IAM API key for the selected Excloud organization. The access token is returned only once during creation and is stored in Terraform state as sensitive. The IAM list API does not return the access token, so reads preserve the token already in state.

## Example Usage

```hcl
resource "excloud_iam_api_key" "terraform" {}

output "iam_api_key_access_token" {
  value     = excloud_iam_api_key.terraform.access_token
  sensitive = true
}
```

## Import

Import by API key hash. Imported resources cannot recover `access_token` because the API returns it only at creation.

```bash
terraform import excloud_iam_api_key.terraform sha256:abc123
```

## Updates and rotation

API keys cannot be updated or rotated in place. Create a new key and delete the old key to rotate credentials.

## Schema

### Read-Only

- `id` (String) Terraform resource ID; the API key hash.
- `hash` (String) API key hash used to identify and delete the key.
- `snip` (String) Non-secret API key prefix.
- `created_at` (String) Creation date.
- `expires_at` (String) Expiration date.
- `access_token` (String, Sensitive) API key access token returned only at creation.
