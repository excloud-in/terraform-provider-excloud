---
page_title: "excloud_email_suppression Resource"
description: |-
  Manages an Excloud Email recipient suppression.
---

# excloud_email_suppression

```hcl
resource "excloud_email_suppression" "user" {
  domain_id     = excloud_email_domain.example.domain_id
  email_address = "user@example.com"
  reason        = "MANUAL"
}
```

Supported reasons are `MANUAL`, `BOUNCE`, `COMPLAINT`, and `UNSUBSCRIBE`.

Import by `domain_id:email_address`:

```bash
terraform import excloud_email_suppression.user 123:user@example.com
```
