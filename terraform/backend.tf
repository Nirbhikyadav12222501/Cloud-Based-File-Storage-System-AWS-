# Optional: configure remote state in an S3 bucket
# Uncomment and fill REPLACE_ME if you want remote state.

# terraform {
#   backend "s3" {
#     bucket = "REPLACE_ME_terraform_state_bucket"
#     key    = "cloud-file-storage/terraform.tfstate"
#     region = "REPLACE_ME"
#   }
# }
