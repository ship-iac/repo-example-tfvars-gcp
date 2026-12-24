// TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

resource "random_pet" "this" {
  keepers = {
    app_version = var.app_version
  }
}
resource "google_storage_bucket_object" "this" {
  bucket  = "shipmate-sandbox-160573387800"
  content = random_pet.this.id
  name    = "repo-example-tfvars-gcp/${var.env}/stacks/platform.txt"
}
output "name" {
  value = random_pet.this.id
}
