terraform {
  required_providers {
    excloud = {
      source = "excloud-dev/excloud"
    }
  }
}

provider "excloud" {}

resource "excloud_email_domain" "example" {
  name             = "example.com"
  mail_from_domain = "mail.example.com"
  auto_create_dns  = true
}

resource "excloud_email_template" "welcome" {
  name      = "welcome"
  subject   = "Welcome to Excloud"
  html_body = "<h1>Hello {{name}}</h1>"
  text_body = "Hello {{name}}"
}

resource "excloud_email_smtp_credential" "app" {
  name      = "app"
  domain_id = excloud_email_domain.example.domain_id
}

resource "excloud_email_configuration_set" "prod" {
  name                = "prod"
  track_opens         = true
  track_clicks        = true
  suppression_reasons = ["BOUNCE", "COMPLAINT"]
  event_webhook_url   = "https://example.com/email-events"
}

resource "excloud_email_suppression" "user" {
  domain_id     = excloud_email_domain.example.domain_id
  email_address = "user@example.com"
  reason        = "MANUAL"
}
