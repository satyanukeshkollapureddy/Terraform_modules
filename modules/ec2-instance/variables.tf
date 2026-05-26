variable "instance_name" {
  description = "This is instance name"
  type        = string
}

variable "instance_ami" {
  description = "This is instance OS AMI"
  type        = string
}

variable "key_name" {
  description = "This is instance key pair"
  type        = string
}

variable "instance_type" {
  description = "This is instance type"
  type        = string
}

variable "root_ebs_volume" {
  description = "This is instance EBS volume size"
  type        = number
}
variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}
