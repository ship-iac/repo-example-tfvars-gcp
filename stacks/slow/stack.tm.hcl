stack {
  name        = "slow"
  description = "slow"
  tags        = ["env/dev"]
  id          = "14306cf8-a68a-47f0-86ca-79f9714e6f45"
}

# Outlives one Google access token (3600 s): the second object is written after the sleep.
generate_hcl "_slow.tf" {
  content {
    resource "terraform_data" "wait" {
      depends_on = [google_storage_bucket_object.this]
      provisioner "local-exec" {
        command = "sleep 3900"
      }
    }
    resource "google_storage_bucket_object" "after" {
      depends_on = [terraform_data.wait]
      bucket     = "shipmate-sandbox-160573387800"
      name       = "repo-example-tfvars-gcp/${var.env}/stacks/slow-after.txt"
      content    = random_pet.this.id
    }
  }
}
