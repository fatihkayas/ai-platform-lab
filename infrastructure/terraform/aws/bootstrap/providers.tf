
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "ai-platform-lab"
      Environment = "shared"
      ManagedBy   = "Terraform"
      Component   = "remote-state"
      Jira        = "KAN-36"
    }
  }
}
