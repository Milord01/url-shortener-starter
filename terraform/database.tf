resource "google_sql_database_instance" "postgres" {
  name             = "url-shortener-postgres"
  database_version = "POSTGRES_15"
  region           = var.region

  deletion_protection = false

  settings {
    edition = "ENTERPRISE"
    tier    = "db-f1-micro"

    availability_type = "ZONAL"

    disk_type       = "PD_SSD"
    disk_size       = 10
    disk_autoresize = false

    ip_configuration {
      ipv4_enabled = true
    }

    backup_configuration {
      enabled = false
    }
  }

  depends_on = [google_project_service.required]
}

resource "google_sql_database" "shortener" {
  name     = var.db_name
  instance = google_sql_database_instance.postgres.name
}

resource "google_sql_user" "backend" {
  name                = var.db_user
  instance            = google_sql_database_instance.postgres.name
  password_wo         = ephemeral.random_password.db_password.result
  password_wo_version = 1
}
