variable "region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Name for the EC2 instance"
  type        = string
}

variable "ami_id" {
  description = "AMI ID to use for the instance"
  type        = string
}

variable "instance_type" {
  description = "Instance type"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "VPC Subnet ID to launch in"
  type        = string
}

variable "vpc_security_group_ids" {
  description = "List of security group IDs to associate with"
  type        = list(string)
  default     = []
}

variable "key_name" {
  description = "Key name of the Key Pair to use for the instance"
  type        = string
  default     = null
}

variable "iam_instance_profile" {
  description = "IAM Instance Profile to launch the instance with. Specified as the name of the Instance Profile."
  type        = string
  default     = null
}
variable "root_volume_size" {
  description = "Size of the root volume in gigabytes"
  type        = number
  default     = 8
}
variable "root_volume_type" {
  description = "Type of the root volume"
  type        = string
  default     = null
}
variable "root_volume_tags" {
  description = "Additional tags for the root volume"
  type        = map(string)
  default     = {}
}
variable "root_delete_on_termination" {
  description = "Delete root volume on termination"
  type        = bool
  default     = false
}

variable "enable_public_ip" {
  description = "Whether to associate a public IP address with an instance in a VPC"
  type        = bool
  default     = false
}

variable "user_data" {
  description = "The user data to provide when launching the instance"
  type        = string
  default     = null
}
variable "ebs_volumes" {
  description = "List of EBS volumes to attach to the instance"
  type        = list(object({
    device_name = string
    size        = number
    type        = optional(string, "gp3")
    encrypted   = optional(bool, true)
    iops        = optional(number)
    throughput  = optional(number)
    tags        = optional(map(string))
  }))
  default     = []
}

variable "ebs_skip_destroy" {
  description = "Set this to true if you want the EBS volumes to remain intact when the instance is terminated"
  type        = bool
  default     = false
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}
