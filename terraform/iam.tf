resource "google_service_account" "backend" {
  account_id   = "url-shortener-backend"
  display_name = "Cloud Run backend del acortador"

  depends_on = [google_project_service.required]
}

resource "google_service_account" "frontend" {
  account_id   = "url-shortener-frontend"
  display_name = "Cloud Run frontend del acortador"

  depends_on = [google_project_service.required]
}

resource "google_project_iam_member" "backend_cloudsql" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.backend.email}"
}

resource "google_secret_manager_secret_iam_member" "backend_db_password" {
  secret_id = google_secret_manager_secret.db_password.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.backend.email}"
}

resource "google_secret_manager_secret_iam_member" "backend_shared_secret" {
  secret_id = google_secret_manager_secret.shared_secret.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.backend.email}"
}

resource "google_secret_manager_secret_iam_member" "frontend_shared_secret" {
  secret_id = google_secret_manager_secret.shared_secret.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.frontend.email}"
}

resource "google_project_iam_member" "evaluator_viewer" {
  project = var.project_id
  role    = "roles/viewer"
  member  = "user:vdrestrepot@unal.edu.co"
}

resource "google_project_iam_member" "evaluator_project_deleter" {
  project = var.project_id
  role    = "roles/resourcemanager.projectDeleter"
  member  = "user:vdrestrepot@unal.edu.co"
}
