bucket = "terraform"
key    = "terraform_prd.tfstate"
region = "us-east-1"

## Force by Export or Jenkins usage credentialID
access_key = "REDACTED_SECRET"
secret_key = "REDACTED_SECRET"

endpoints = {
  s3 = "http://203.0.113.10"
}

skip_credentials_validation = true
skip_metadata_api_check     = true
skip_region_validation      = true
skip_requesting_account_id  = true
use_path_style              = true