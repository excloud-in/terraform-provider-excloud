---
page_title: "excloud_email_configuration_set Resource"
description: |-
  Manages an Excloud Email configuration set.
---

# excloud_email_configuration_set

```hcl
resource "excloud_email_configuration_set" "prod" {
  name                    = "prod"
  track_opens             = true
  track_clicks            = true
  list_management_enabled = true
  suppression_reasons     = ["BOUNCE", "COMPLAINT"]
  event_webhook_url       = "https://example.com/email-events"
}
```

`suppression_reasons` may contain `BOUNCE` and `COMPLAINT`.

Import by configuration set ID:

```bash
terraform import excloud_email_configuration_set.prod 123
```
