output "launch_template_ids" {
  description = "Map of launch template name to ID"
  value = {
    for name, lt in aws_launch_template.this :
    name => lt.id
  }
}

output "launch_template_arns" {
  description = "Map of launch template name to ARN"
  value = {
    for name, lt in aws_launch_template.this :
    name => lt.arn
  }
}

output "launch_template_latest_versions" {
  description = "Map of launch template name to latest version"
  value = {
    for name, lt in aws_launch_template.this :
    name => lt.latest_version
  }
}

output "launch_template_names" {
  description = "Map of launch template name to actual name"
  value = {
    for name, lt in aws_launch_template.this :
    name => lt.name
  }
}