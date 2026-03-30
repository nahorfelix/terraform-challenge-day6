# After bootstrap apply, use this backend block in a DIFFERENT root module
# (not in the same folder that created the bucket — avoid chicken-and-egg).
#
# terraform {
#   backend "s3" {
#     bucket         = "your-bucket-from-output"
#     key            = "global/s3/terraform.tfstate"
#     region         = "us-east-1"
#     dynamodb_table = "your-lock-table-name"
#     encrypt        = true
#   }
# }
