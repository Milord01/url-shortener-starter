resource "google_artifact_registry_repository" "images" {
  location      = var.region
  repository_id = var.artifact_repository_name
  description   = "Imagenes Docker del acortador de enlaces"
  format        = "DOCKER"

  depends_on = [google_project_service.required]
}
