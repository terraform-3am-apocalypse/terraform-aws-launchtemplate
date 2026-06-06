terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

# ================================================
# LAUNCH TEMPLATES
# Generic - creates whatever user defines
# Blueprint for EC2 instances in ASG
# ================================================

resource "aws_launch_template" "this" {
  for_each = var.launch_templates

  name        = "${var.project_name}-${each.key}-lt"
  description = "Launch template for ${var.project_name} ${each.key}"
  image_id    = each.value.ami_id

  instance_type = each.value.instance_type

  # Key pair - optional
  key_name = each.value.key_name != "" ? each.value.key_name : null

  # Network interface settings
  network_interfaces {
    associate_public_ip_address = each.value.associate_public_ip
    security_groups             = each.value.security_group_ids
    delete_on_termination       = true
  }

  # IAM instance profile - optional
  dynamic "iam_instance_profile" {
    for_each = each.value.iam_instance_profile != "" ? [1] : []
    content {
      name = each.value.iam_instance_profile
    }
  }

  # User data - optional
  user_data = each.value.user_data != "" ? base64encode(each.value.user_data) : null

  # Root volume settings
  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_size           = each.value.volume_size
      volume_type           = each.value.volume_type
      delete_on_termination = each.value.delete_on_termination
      encrypted             = each.value.encrypted
    }
  }

  # Always use latest version
  update_default_version = true

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      {
        Name        = "${var.project_name}-${each.key}"
        Environment = var.environment
        ManagedBy   = "Terraform"
      },
      var.tags
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      {
        Name        = "${var.project_name}-${each.key}-volume"
        Environment = var.environment
        ManagedBy   = "Terraform"
      },
      var.tags
    )
  }

  tags = merge(
    {
      Name        = "${var.project_name}-${each.key}-lt"
      Environment = var.environment
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}