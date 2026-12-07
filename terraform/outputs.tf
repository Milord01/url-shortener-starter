output "frontend_url" {
  description = "URL publica del frontend. Copia este valor a ENTREGA.yaml."
  value       = google_cloud_run_v2_service.frontend.uri
}

output "backend_url" {
  description = "URL del backend usada por el frontend."
  value       = google_cloud_run_v2_service.backend.uri
}

output "cloud_sql_connection_name" {
  description = "Nombre de conexion usado por Cloud Run para Cloud SQL."
  value       = google_sql_database_instance.postgres.connection_name
}

output "artifact_registry_repository" {
  description = "Repositorio Docker creado por Terraform."
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_repository_name}"
}
