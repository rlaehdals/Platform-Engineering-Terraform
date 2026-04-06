variable "function_name" {}
variable "image_uri" {}
variable "variables" {}
variable "retention_days" {}
variable "timeout" {}

variable "policy_name" {}
variable "policy_desc" {}
variable "policy_content" {}
variable "assume_role_name" {}
variable "vpc_config" {
  default = null
}
variable "memory_size" {}
variable "lambda_trust_policy" {}
variable "ephemeral_storage" {
  default = 512
}

variable "file_system_config" {
  default = null
}