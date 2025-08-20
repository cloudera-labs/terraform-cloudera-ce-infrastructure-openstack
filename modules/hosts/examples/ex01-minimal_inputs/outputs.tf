# Outputs for the minimal OpenStack example

output "instance_details" {
  description = "Details of created instances"
  sensitive   = true
  value = {
    instances    = module.example_vms.hosts
    floating_ips = module.example_vms.floating_ips
    ip_addresses = module.example_vms.instance_ips
  }
}

output "instance_names" {
  description = "Names of created instances"
  value       = [for instance in module.example_vms.hosts : instance.name]
}

output "instance_ids" {
  description = "IDs of created instances"
  value       = [for instance in module.example_vms.hosts : instance.id]
}

output "private_ips" {
  description = "Private IP addresses of instances"
  value       = [for instance in module.example_vms.hosts : instance.access_ip_v4]
}

output "floating_ips" {
  description = "Floating IP addresses assigned to instances"
  value       = module.example_vms.floating_ips
}

output "instance_summary" {
  description = "Summary of created instances with key information"
  value = {
    for instance in module.example_vms.hosts : instance.name => {
      id         = instance.id
      private_ip = instance.access_ip_v4
      flavor_id  = instance.flavor_id
    }
  }
} 