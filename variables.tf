variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

# ================================================
# GENERIC LAUNCH TEMPLATE DEFINITION
# User defines their own launch templates
# Works for ANY project!
# ================================================

variable "launch_templates" {
  description = "Map of launch templates to create"
  type = map(object({
    ami_id                 = string
    instance_type          = string
    key_name               = optional(string, "")
    security_group_ids     = list(string)
    iam_instance_profile   = optional(string, "")
    user_data              = optional(string, "")
    associate_public_ip    = optional(bool, false)
    volume_size            = optional(number, 20)
    volume_type            = optional(string, "gp3")
    delete_on_termination  = optional(bool, true)
    encrypted              = optional(bool, true)
  }))
}

variable "tags" {
  description = "Additional tags for all resources"
  type        = map(string)
  default     = {}
}