variable "environment" {
  type = string
  description = "The environment to deploy the infrastructure to"
}
variable "project_name" {
  type = string
  description = "The name of the project"
}
variable "region" {
  type = string
  description = "The region to deploy the infrastructure to"
  default = "eu-central-1"
}
variable "vcp_cidr" {
  type = string
  description = "The CIDR block for the VPC"
  default = "10.0.0.0/16"
}
variable "azs" {
  type = list(string)
  description = "The availability zones to deploy the infrastructure to"
  default = ["eu-central-1a", "eu-central-1b", "eu-central-1c"]
}
variable "ignore_tags" {
  type        = bool
  description = "Whether the AWS provider should ignore tags with the configured key prefixes on all resources"
  default     = false
}