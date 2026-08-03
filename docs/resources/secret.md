---
page_title: "excloud_secret Resource"
subcategory: "Secrets"
description: |-
  Creates and manages a write-only Excloud secret.
---

# excloud_secret (Resource)

Creates an Excloud secret and stores new versions when `value` changes. The Secrets API never returns plaintext values; refresh preserves `value` from prior Terraform state and imported secrets have no recoverable value. This resource never calls the Secrets reveal endpoint.

`Sensitive` only redacts Terraform CLI and UI output. It does not encrypt Terraform state. Use an encrypted or otherwise protected state backend.

## Example Usage

```terraform
variable "database_password" {
  type      = string
  sensitive = true
}

resource "excloud_secret" "database_password" {
  path        = "/app/database/password"
  value       = var.database_password
  description = "Application database password"
  labels_json = jsonencode({ environment = "production" })
}
```

## Schema

### Required

- `path` (String) Secret path. The API stores it slash-prefixed; the provider preserves the configured value to avoid normalization diffs. Path changes replace the resource.

### Optional

- `value` (String, Sensitive) Secret plaintext on create or when rotating the value. It is preserved from prior state because the API does not return it.
- `description` (String) Secret description. The provider preserves the configured value because the API trims surrounding whitespace. Changes replace the resource because the API has no metadata update operation.
- `labels_json` (String) JSON labels object. Changes replace the resource. Labels are validated as JSON; configured formatting is preserved in state.

### Read-Only

- `id` (String) Numeric secret ID.
- `org_id` (Number) Owning organization ID.
- `created_at` (String) Creation timestamp.
- `updated_at` (String) Last metadata update timestamp.
- `version` (Number) Latest secret version number.

## Import

Import by numeric secret ID:

```shell
terraform import excloud_secret.database_password 123
```

The imported resource cannot recover its plaintext `value`; configure it before attempting a value rotation.
