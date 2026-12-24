// TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

resource "terraform_data" "wait" {
  depends_on = [
    google_storage_bucket_object.this,
  ]
  provisioner "local-exec" {
    command = "sleep 3900"
  }
}
resource "google_storage_bucket_object" "after" {
  bucket  = "shipmate-sandbox-160573387800"
  content = random_pet.this.id
  depends_on = [
    terraform_data.wait,
  ]
  name = "repo-example-tfvars-gcp/${var.env}/stacks/slow-after.txt"
}
