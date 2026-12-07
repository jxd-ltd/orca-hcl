# A static site on S3, one bucket per region, with encrypted state.

terraform {
  required_version = ">= 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  encryption {
    key_provider "pbkdf2" "state" {
      passphrase = var.state_passphrase
    }

    method "aes_gcm" "state" {
      keys = key_provider.pbkdf2.state
    }

    state {
      method   = method.aes_gcm.state
      enforced = true
    }
  }
}

variable "regions" {
  type        = set(string)
  description = "Regions that serve the site."
  default     = ["eu-west-2", "us-east-1"]
}

variable "state_passphrase" {
  type      = string
  sensitive = true

  validation {
    condition     = length(var.state_passphrase) >= 16
    error_message = "The passphrase needs at least 16 characters."
  }
}

provider "aws" {
  alias    = "by_region"
  for_each = var.regions
  region   = each.key
}

locals {
  site   = "docs"
  tags   = { project = local.site, managed_by = "tofu" }
  prefix = "${local.site}-${terraform.workspace}"

  /* One bucket name per region. */
  buckets = { for region in var.regions : region => "${local.prefix}-${region}" }
}

resource "aws_s3_bucket" "site" {
  for_each = local.buckets
  provider = aws.by_region[each.key]

  bucket        = each.value
  force_destroy = terraform.workspace != "production"
  tags          = merge(local.tags, { region = each.key })
}

resource "aws_s3_bucket_policy" "public_read" {
  for_each = aws_s3_bucket.site
  provider = aws.by_region[each.key]

  bucket = each.value.id
  policy = <<-EOT
    {
      "Version": "2012-10-17",
      "Statement": [{
        "Effect": "Allow",
        "Principal": "*",
        "Action": "s3:GetObject",
        "Resource": "${each.value.arn}/*"
      }]
    }
  EOT
}

output "bucket_urls" {
  description = "Website address for each region."
  value       = [for b in aws_s3_bucket.site : "https://${b.bucket_regional_domain_name}"]
}

output "summary" {
  value = <<-EOT
    %{for region, name in local.buckets~}
    ${region}: ${name}
    %{endfor~}
  EOT
}
