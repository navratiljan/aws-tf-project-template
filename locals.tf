
data "aws_caller_identity" "current" {}
data "aws_partition" "current" {}
locals {
  tags = {
    env      = var.environment
    project  = var.project_name
    location = var.region
  }

  infix = "${var.project_name}-${var.environment}"
  prefix = "${var.project_name}-${var.environment}"

  account_id      = data.aws_caller_identity.current.account_id
  azs      = slice(data.aws_availability_zones.available.names, 0, 3)
}

data "aws_availability_zones" "available" {
  state = "available"
}
