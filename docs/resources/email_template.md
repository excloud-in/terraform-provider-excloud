---
page_title: "excloud_email_template Resource"
description: |-
  Manages an Excloud Email template.
---

# excloud_email_template

```hcl
resource "excloud_email_template" "welcome" {
  name      = "welcome"
  subject   = "Welcome to Excloud"
  html_body = "<h1>Hello {{name}}</h1>"
  text_body = "Hello {{name}}"
}
```

Import by template ID:

```bash
terraform import excloud_email_template.welcome 123
```
