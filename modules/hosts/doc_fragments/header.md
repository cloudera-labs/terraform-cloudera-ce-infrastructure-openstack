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
