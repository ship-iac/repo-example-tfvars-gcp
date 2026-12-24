globals {
  version = "2"
  project = "project-e3533297-f57e-4825-a0c"
}

generate_hcl "_backend.tf" {
  content {
    terraform {
      backend "gcs" {
        bucket = "shipmate-tfvars-gcp-160573387800"
        prefix = "${var.env}${terramate.stack.path.absolute}"
      }
    }
  }
}

generate_hcl "_providers.tf" {
  content {
    terraform {
      required_providers {
        random = {
          source  = "hashicorp/random"
          version = "~> 3.0"
        }
        google = {
          source  = "hashicorp/google"
          version = "~> 8.12"
        }
      }
    }
    # Written out: shipmate passes no GOOGLE_* variable to a cell.
    provider "google" {
      project = global.project
      region  = "us-east1"
    }
  }
}

generate_hcl "_variables.tf" {
  content {
    variable "env" { type = string }
    variable "app_version" {
      type    = string
      default = global.version
    }
  }
}

generate_hcl "_main.tf" {
  content {
    resource "random_pet" "this" {
      keepers = {
        app_version = var.app_version
      }
    }
    resource "google_storage_bucket_object" "this" {
      bucket  = "shipmate-sandbox-160573387800"
      name    = "repo-example-tfvars-gcp/${var.env}${terramate.stack.path.absolute}.txt"
      content = random_pet.this.id
    }
    output "name" {
      value = random_pet.this.id
    }
  }
}
