# Terraform AWS Launch Template Module

A generic Terraform module to create EC2 Launch Templates.
Works for ANY project!

## Usage

```hcl
module "launch_template" {
  source  = "terraform-3am-apocalypse/launch-template/aws"
  version = "1.0.0"

  project_name = "my-project"
  environment  = "prod"

  launch_templates = {
    "web" = {
      ami_id             = "ami-0abcdef1234567890"
      instance_type      = "t2.micro"
      security_group_ids = ["sg-12345"]
      user_data          = "#!/bin/bash\nyum update -y"
    }
  }
}