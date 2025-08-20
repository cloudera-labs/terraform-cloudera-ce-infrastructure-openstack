# Example: Minimal OpenStack VM deployment
# This example demonstrates the basic usage of the tf_hosts_openstack module

terraform {
  required_version = ">= 0.13"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = ">= 1.48.0"
    }
  }
}

# Configure the OpenStack Provider
provider "openstack" {
  # Configuration will be taken from environment variables:
  # OS_AUTH_URL, OS_USERNAME, OS_PASSWORD, OS_TENANT_NAME, etc.
}

# Data sources to get existing OpenStack resources
data "openstack_networking_network_v2" "external" {
  name = var.external_network_name
}

data "openstack_networking_network_v2" "internal" {
  name = var.internal_network_name
}

# Use the tf_hosts_openstack module
module "example_vms" {
  source = "../../"

  name         = var.instance_name
  quantity     = var.instance_count
  flavor_name  = var.flavor_name
  image_name   = var.image_name
  ssh_key_pair = var.ssh_key_pair

  networks = [{
    uuid           = data.openstack_networking_network_v2.internal.id
    fixed_ip_v4    = null
    access_network = true
  }]

  security_groups  = var.security_groups
  public_ip        = var.assign_floating_ip
  floating_ip_pool = var.assign_floating_ip ? var.external_network_name : null

  root_volume = {
    delete_on_termination = true
    volume_size           = var.root_volume_size
    volume_type           = var.volume_type
  }

  tags = {
    Environment = var.environment
    Project     = "openstack-example"
    CreatedBy   = "terraform"
  }
} 