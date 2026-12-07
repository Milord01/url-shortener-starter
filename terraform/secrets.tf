ephemeral "random_password" "db_password" {
  length           = 32
  special          = true
  override_special = "-_"
}

ephemeral "random_password" "shared_secret" {
  length           = 32
  special          = true
  override_special = "-_"
}

resource "google_secret_manager_secret" "db_password" {
  secret_id = "url-shortener-db-password"

  replication {
    auto {}
  }

  depends_on = [google_project_service.required]
}

resource "google_secret_manager_secret_version" "db_password" {
  secret                 = google_secret_manager_secret.db_password.id
  secret_data_wo         = ephemeral.random_password.db_password.result
  secret_data_wo_version = 1
}

resource "google_secret_manager_secret" "shared_secret" {
  secret_id = "url-shortener-shared-secret"

  replication {
    auto {}
  }

  depends_on = [google_project_service.required]
}

resource "google_secret_manager_secret_version" "shared_secret" {
  secret                 = google_secret_manager_secret.shared_secret.id
  secret_data_wo         = ephemeral.random_password.shared_secret.result
  secret_data_wo_version = 1
}
