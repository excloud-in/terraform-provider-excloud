---
page_title: "excloud_email_domain Resource"
description: |-
  Manages an Excloud Email sender domain.
---

# excloud_email_domain

Manages an Excloud Email sender domain and exposes the DNS records required for verification.

## Example Usage

```hcl
resource "excloud_email_domain" "example" {
  name             = "example.com"
  mail_from_domain = "mail.example.com"
  auto_create_dns  = true
}
```

When `auto_create_dns` is true, the caller must also have permission to create Excloud DNS records and the domain or a parent domain must already exist as an Excloud DNS zone.

The `dns_records` attribute is computed and contains the TXT, MX, SPF, DKIM, custom MAIL FROM, and DMARC records needed to verify the domain.

## Import

Import by domain ID:

```bash
terraform import excloud_email_domain.example 123
```

## Schema

Required: `name`.

Optional: `mail_from_domain`, `auto_create_dns`.

Computed: `id`, `domain_id`, `state`, `verification_id`, `dkim_selector`, `spf_status`, `dkim_status`, `dmarc_status`, `dns_records`, `created_at`, `updated_at`.
