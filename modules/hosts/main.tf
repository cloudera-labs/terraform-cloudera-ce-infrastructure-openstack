# Copyright 2025 Cloudera, Inc.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

terraform {
  required_version = ">= 0.13"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = ">= 1.48.0"
    }
  }
}

data "openstack_images_image_v2" "host" {
  name        = var.image_name
  most_recent = true
}

resource "openstack_compute_instance_v2" "host" {
  count = var.quantity == 0 ? 1 : var.quantity

  name        = var.quantity == 0 ? var.name : format("%s-%02d", var.name, count.index + var.offset + 1)
  flavor_name = var.flavor_name
  # Note: image_id is not set when using block_device configuration

  key_pair = var.ssh_key_pair

  # Network configuration
  dynamic "network" {
    for_each = var.networks
    content {
      uuid           = network.value.uuid
      fixed_ip_v4    = network.value.fixed_ip_v4
      access_network = network.value.access_network
    }
  }

  # Security groups
  security_groups = var.security_groups

  # Block device configuration - this handles the image
  block_device {
    uuid                  = data.openstack_images_image_v2.host.id
    source_type           = "image"
    destination_type      = "volume"
    boot_index            = 0
    delete_on_termination = var.root_volume.delete_on_termination
    volume_size           = var.root_volume.volume_size
    volume_type           = var.root_volume.volume_type
  }

  # Metadata/tags
  metadata = merge(var.tags, {
    Name = var.quantity == 0 ? var.name : format("%s-%02d", var.name, count.index + var.offset + 1)
  })

  # User data if provided
  user_data = var.user_data

  # Availability zone
  availability_zone = var.availability_zones != null ? var.availability_zones[count.index % length(var.availability_zones)] : null
}

# Create floating IPs if requested
resource "openstack_networking_floatingip_v2" "host" {
  count = var.public_ip && var.floating_ip_pool != null ? (var.quantity == 0 ? 1 : var.quantity) : 0

  pool = var.floating_ip_pool
}

# Associate floating IPs - using the correct resource type
resource "openstack_networking_floatingip_associate_v2" "host" {
  count = var.public_ip && var.floating_ip_pool != null ? (var.quantity == 0 ? 1 : var.quantity) : 0

  floating_ip = openstack_networking_floatingip_v2.host[count.index].address
  port_id     = openstack_compute_instance_v2.host[count.index].network[0].port
} 