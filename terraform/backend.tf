terraform {
  backend "gcs" {
    bucket = "acortador-terraform-state-2026-12345"
    prefix = "terraform/state"
  }
}
