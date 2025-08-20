<!-- BEGIN_TF_DOCS -->
# Terraform Module for OpenStack Hosts

The `hosts` module contains resource files to provision and manage OpenStack Virtual Machine instances with flexible configuration options for compute resources, storage volumes. This module is designed for Cloudera on premise infrastructure deployments on OpenStack.

## Key Features

- **Flexible VM Provisioning**: Create multiple instances with configurable naming patterns, support for availability zones, and customizable flavors and images.
- **Network Configuration**: Support for multiple networks, fixed IPs, floating IPs, and security groups.
- **Storage Management**: Customizable root volume settings (size, type, deletion policy) and support for attaching additional volumes with configurable device paths and mount points.
- **Resource Tagging**: Apply metadata/tags to all provisioned resources.
- **Comprehensive Outputs**: Returns detailed instance information including IPs and attached volumes.

## Usage

The [examples](./examples) directory has example of using this module:

* `ex01-minimal_inputs` demonstrates how this module can be used to create a number of hosts.

The sample `terraform.tfvars.sample` describes the required inputs for the example.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 0.13 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | >= 1.48.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_openstack"></a> [openstack](#provider\_openstack) | >= 1.48.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [openstack_blockstorage_volume_v3.inventory](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/blockstorage_volume_v3) | resource |
| [openstack_compute_instance_v2.host](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/compute_instance_v2) | resource |
| [openstack_compute_volume_attach_v2.inventory](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/compute_volume_attach_v2) | resource |
| [openstack_networking_floatingip_associate_v2.host](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_floatingip_associate_v2) | resource |
| [openstack_networking_floatingip_v2.host](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_floatingip_v2) | resource |
| [openstack_images_image_v2.host](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/data-sources/images_image_v2) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_flavor_name"></a> [flavor\_name](#input\_flavor\_name) | Flavor name for the instances (e.g., m1.small, m1.medium) | `string` | n/a | yes |
| <a name="input_image_name"></a> [image\_name](#input\_image\_name) | Image name for the hosts (will use most recent version) | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Instance name. If 'quantity' is set, name will be <name>-NN. | `string` | n/a | yes |
| <a name="input_networks"></a> [networks](#input\_networks) | List of networks to attach to the instances | <pre>list(object({<br/>    uuid           = string<br/>    fixed_ip_v4    = optional(string)<br/>    access_network = optional(bool, false)<br/>  }))</pre> | n/a | yes |
| <a name="input_ssh_key_pair"></a> [ssh\_key\_pair](#input\_ssh\_key\_pair) | SSH key pair name registered in OpenStack | `string` | n/a | yes |
| <a name="input_availability_zones"></a> [availability\_zones](#input\_availability\_zones) | List of availability zones to distribute instances across | `list(string)` | `null` | no |
| <a name="input_floating_ip_pool"></a> [floating\_ip\_pool](#input\_floating\_ip\_pool) | Name of the floating IP pool (required if public\_ip is true) | `string` | `null` | no |
| <a name="input_offset"></a> [offset](#input\_offset) | Number offset for instance name | `number` | `0` | no |
| <a name="input_public_ip"></a> [public\_ip](#input\_public\_ip) | Flag to assign floating IP addresses to the hosts | `bool` | `false` | no |
| <a name="input_quantity"></a> [quantity](#input\_quantity) | Number of instances. Defaults to a single instance without numbering (bare name). | `number` | `0` | no |
| <a name="input_root_volume"></a> [root\_volume](#input\_root\_volume) | Root volume details | <pre>object({<br/>    delete_on_termination = optional(bool, true)<br/>    volume_size           = optional(number, 100)<br/>    volume_type           = optional(string)<br/>  })</pre> | `{}` | no |
| <a name="input_security_groups"></a> [security\_groups](#input\_security\_groups) | List of security group names to attach to the instances | `list(string)` | <pre>[<br/>  "default"<br/>]</pre> | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of metadata/tags applied to all OpenStack instances. | `map(any)` | `{}` | no |
| <a name="input_user_data"></a> [user\_data](#input\_user\_data) | User data script to run on instance startup | `string` | `null` | no |
| <a name="input_volumes"></a> [volumes](#input\_volumes) | List of additional volumes to attach to instances | <pre>list(object({<br/>    device_name = string<br/>    mount       = string<br/>    volume_size = optional(number, 100)<br/>    volume_type = optional(string)<br/>    description = optional(string, "Additional storage volume")<br/>    tags        = optional(map(string), {})<br/>    }<br/>    )<br/>  )</pre> | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_floating_ips"></a> [floating\_ips](#output\_floating\_ips) | Floating IP addresses assigned to instances |
| <a name="output_hosts"></a> [hosts](#output\_hosts) | OpenStack compute instances |
| <a name="output_instance_ips"></a> [instance\_ips](#output\_instance\_ips) | Map of instance names to their IP addresses |
| <a name="output_storage_volumes"></a> [storage\_volumes](#output\_storage\_volumes) | Additional Storage Volumes attached to instances |
<!-- END_TF_DOCS -->