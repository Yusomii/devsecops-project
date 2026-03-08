terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

# The Vault: This is your private Docker Registry in the cloud
resource "aws_ecr_repository" "project_repo" {
  name                 = "devsecops-project-repo"
  image_tag_mutability = "IMMUTABLE" # Prevents attackers from overwriting tags

  image_scanning_configuration {
    scan_on_push = true # AWS will scan the image for vulnerabilities on every push
  }

  encryption_configuration {
    encryption_type = "KMS" # Encrypts the images at rest
  }
}

# This will print the URL we need for the next step
output "repository_url" {
  value = aws_ecr_repository.project_repo.repository_url
}