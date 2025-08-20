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

output "hosts" {
  value       = openstack_compute_instance_v2.host
  description = "OpenStack compute instances"
}

output "floating_ips" {
  value       = var.public_ip ? openstack_networking_floatingip_v2.host[*].address : []
  description = "Floating IP addresses assigned to instances"
}

output "storage_volumes" {
  value       = local.attached_volumes_by_instance
  description = "Additional Storage Volumes attached to instances"
}

output "instance_ips" {
  value = {
    for idx, instance in openstack_compute_instance_v2.host :
    instance.name => {
      private_ip = instance.access_ip_v4
      public_ip  = var.public_ip && var.floating_ip_pool != null ? openstack_networking_floatingip_v2.host[idx].address : null
    }
  }
  description = "Map of instance names to their IP addresses"
} 