// TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

terraform {
  backend "gcs" {
    bucket = "shipmate-tfvars-gcp-160573387800"
    prefix = "${var.env}/stacks/platform"
  }
}
