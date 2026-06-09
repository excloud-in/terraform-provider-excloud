---
page_title: "excloud_email_smtp_credential Resource"
description: |-
  Manages Excloud Email SMTP credentials.
---

# excloud_email_smtp_credential

```hcl
resource "excloud_email_smtp_credential" "app" {
  name      = "app"
  domain_id = excloud_email_domain.example.domain_id
}
```

The referenced sender domain must be verified before SMTP credentials can be created. The generated `password` attribute is sensitive and is returned only at creation.

Import by credential ID:

```bash
terraform import excloud_email_smtp_credential.app 123
```
