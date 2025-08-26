# Copyright 2025 Cloudera, Inc.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

variable "tags" {
  type        = map(any)
  default     = {}
  description = "Map of metadata/tags applied to all OpenStack instances."
}

variable "ssh_key_pair" {
  type        = string
  description = "SSH key pair name registered in OpenStack"
}

# ------- Instances -------

variable "name" {
  type        = string
  description = "Instance name. If 'quantity' is set, name will be <name>-NN."
}

variable "quantity" {
  type        = number
  description = "Number of instances. Defaults to a single instance without numbering (bare name)."
  default     = 0
}

variable "offset" {
  type        = number
  description = "Number offset for instance name"
  default     = 0
}

variable "networks" {
  type = list(object({
    uuid           = string
    fixed_ip_v4    = optional(string)
    access_network = optional(bool, false)
  }))
  description = "List of networks to attach to the instances"
}

variable "security_groups" {
  type        = list(string)
  description = "List of security group names to attach to the instances"
  default     = ["default"]
}

variable "public_ip" {
  type        = bool
  description = "Flag to assign floating IP addresses to the hosts"
  default     = false
}

variable "floating_ip_pool" {
  type        = string
  description = "Name of the floating IP pool (required if public_ip is true)"
  default     = null
}

variable "flavor_name" {
  type        = string
  description = "Flavor name for the instances (e.g., m1.small, m1.medium)"
}

variable "image_name" {
  type        = string
  description = "Image name for the hosts (will use most recent version)"
}

variable "availability_zones" {
  type        = list(string)
  description = "List of availability zones to distribute instances across"
  default     = null
}

variable "user_data" {
  type        = string
  description = "User data script to run on instance startup"
  default     = null
}

variable "root_volume" {
  type = object({
    delete_on_termination = optional(bool, true)
    volume_size           = optional(number, 100)
    volume_type           = optional(string)
  })
  description = "Root volume details"
  default     = {}
}

# ------- Additional Storage Volumes -------
variable "volumes" {
  type = list(object({
    device_name = string
    mount       = string
    volume_size = optional(number, 100)
    volume_type = optional(string)
    description = optional(string, "Additional storage volume")
    tags        = optional(map(string), {})
    }
    )
  )
  description = "List of additional volumes to attach to instances"
  default     = null
} 