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

locals {
  volumes = flatten([
    for idx in range(0, var.quantity == 0 ? 1 : var.quantity) :
    [
      for node_vol in coalesce(var.volumes, []) :
      {
        node_index        = idx
        instance_name     = openstack_compute_instance_v2.host[idx].name
        instance_id       = openstack_compute_instance_v2.host[idx].id
        availability_zone = null
        device            = node_vol.device_name
        mount             = node_vol.mount
        size              = node_vol.volume_size
        type              = node_vol.volume_type
        description       = node_vol.description
        tags              = node_vol.tags
      }
    ]
  ])
}

resource "openstack_blockstorage_volume_v3" "inventory" {
  for_each = { for idx, volume in local.volumes : idx => volume }

  name              = "${each.value.instance_name}-${each.value.device}"
  description       = each.value.description
  size              = each.value.size
  volume_type       = each.value.type
  availability_zone = each.value.availability_zone

  metadata = merge(each.value.tags, {
    Name     = "${each.value.instance_name}-${each.value.device}"
    mount    = each.value.mount
    instance = each.value.instance_name
  })
}

resource "openstack_compute_volume_attach_v2" "inventory" {
  for_each = { for idx, volume in local.volumes : idx => volume }

  instance_id = each.value.instance_id
  volume_id   = openstack_blockstorage_volume_v3.inventory[each.key].id
  device      = each.value.device
}

locals {
  # Details for all attached volumes
  attached_volumes = [
    for idx, volume in local.volumes :
    {
      "vol_name" = openstack_blockstorage_volume_v3.inventory[idx].name
      "vol_id"   = openstack_compute_volume_attach_v2.inventory[idx].volume_id
      "instance" = openstack_compute_volume_attach_v2.inventory[idx].instance_id
      "device"   = openstack_compute_volume_attach_v2.inventory[idx].device
      "mount"    = openstack_blockstorage_volume_v3.inventory[idx].metadata["mount"]
    }
    if length(openstack_blockstorage_volume_v3.inventory) > 0
  ]

  # Attached volume details grouped by instance
  attached_volumes_by_instance = {
    for vol in local.attached_volumes :
    vol.instance =>
    {
      vol_name = vol.vol_name
      vol_id   = vol.vol_id
      device   = vol.device
      mount    = vol.mount
    }...
  }
} 