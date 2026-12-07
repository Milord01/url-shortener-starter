variable "project_id" {
  description = "ID del proyecto de Google Cloud."
  type        = string
}

variable "region" {
  description = "Region principal para Cloud Run, Cloud SQL y Artifact Registry."
  type        = string
  default     = "us-central1"
}

variable "db_name" {
  description = "Nombre de la base de datos PostgreSQL."
  type        = string
  default     = "shortener"
}

variable "db_user" {
  description = "Usuario PostgreSQL usado por el backend."
  type        = string
  default     = "shortener"
}

variable "backend_service_name" {
  description = "Nombre del servicio Cloud Run del backend."
  type        = string
  default     = "url-shortener-backend"
}

variable "frontend_service_name" {
  description = "Nombre del servicio Cloud Run del frontend."
  type        = string
  default     = "url-shortener-frontend"
}

variable "artifact_repository_name" {
  description = "Nombre del repositorio Docker de Artifact Registry."
  type        = string
  default     = "url-shortener"
}

variable "backend_image" {
  description = "Imagen completa del backend almacenada en Artifact Registry."
  type        = string
}

variable "frontend_image" {
  description = "Imagen completa del frontend almacenada en Artifact Registry."
  type        = string
}
