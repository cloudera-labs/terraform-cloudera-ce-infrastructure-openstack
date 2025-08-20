# Variables for the minimal OpenStack example

variable "instance_name" {
  type        = string
  description = "Base name for the instances"
  default     = "example-vm"
}

variable "instance_count" {
  type        = number
  description = "Number of instances to create"
  default     = 1
}

variable "flavor_name" {
  type        = string
  description = "OpenStack flavor name (e.g., m1.small, m1.medium)"
  default     = "m1.small"
}

variable "image_name" {
  type        = string
  description = "Name of the OpenStack image to use"
  default     = "ubuntu-20.04"
}

variable "ssh_key_pair" {
  type        = string
  description = "Name of the SSH key pair registered in OpenStack"
}

variable "external_network_name" {
  type        = string
  description = "Name of the external network for floating IPs"
  default     = "external"
}

variable "internal_network_name" {
  type        = string
  description = "Name of the internal network to attach instances to"
  default     = "internal"
}

variable "security_groups" {
  type        = list(string)
  description = "List of security groups to assign to instances"
  default     = ["default"]
}

variable "assign_floating_ip" {
  type        = bool
  description = "Whether to assign floating IPs to instances"
  default     = false
}

variable "root_volume_size" {
  type        = number
  description = "Size of the root volume in GB"
  default     = 20
}

variable "volume_type" {
  type        = string
  description = "Type of volume to create"
  default     = null
}

variable "environment" {
  type        = string
  description = "Environment tag"
  default     = "development"
} 