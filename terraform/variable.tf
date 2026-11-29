variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "ap-south-1"

}
variable "name" {
  description = "The name of the project"
  type        = string
  default     = "tws-e-commerce-app"

}
variable "instance_type" {
  description = "The type of EC2 instance to use"
  type        = string
  default     = "m7i-flex.large"

}
variable "key_pair_name" {
  description = "The name of the key pair to use for SSH access"
  type        = string
  default     = "terraform-key"

}