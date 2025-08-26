# Minimal OpenStack VM Example

This example demonstrates the basic usage of the `tf_hosts_openstack` module to create virtual machines on OpenStack.

## Prerequisites

1. **OpenStack Environment**: You need access to an OpenStack cloud environment
2. **Terraform**: Version >= 0.13
3. **OpenStack Credentials**: Set up your OpenStack credentials via environment variables or clouds.yaml
4. **SSH Key Pair**: A key pair registered in OpenStack

## Required Environment Variables

Set the following environment variables for OpenStack authentication:

```bash
export OS_AUTH_URL=https://your-openstack-endpoint:5000/v3
export OS_USERNAME=your-username
export OS_PASSWORD=your-password
export OS_PROJECT_NAME=your-project
export OS_USER_DOMAIN_NAME=default
export OS_PROJECT_DOMAIN_NAME=default
export OS_REGION_NAME=your-region
```

## Usage

1. **Copy the example configuration**:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. **Edit terraform.tfvars** with your specific values:
   - Update `ssh_key_pair` with your OpenStack key pair name
   - Adjust `flavor_id`, `image_name`, and network names as needed
   - Set `assign_floating_ip = true` if you want public access

3. **Initialize Terraform**:
   ```bash
   terraform init
   ```

4. **Review the plan**:
   ```bash
   terraform plan
   ```

5. **Apply the configuration**:
   ```bash
   terraform apply
   ```

## What This Example Creates

- 1 OpenStack compute instance (by default)
- Uses the specified flavor and image
- Attaches to the internal network
- Optionally assigns a floating IP for external access
- Applies security groups for network access control

## Customization

You can customize the deployment by modifying variables in `terraform.tfvars`:

- **Multiple instances**: Set `instance_count = 3`
- **Different size**: Change `flavor_id = "m1.medium"`
- **Public access**: Set `assign_floating_ip = true`
- **Larger disk**: Set `root_volume_size = 50`

## Cleanup

To destroy the created resources:

```bash
terraform destroy
```

## Next Steps

Once comfortable with this minimal example, you can:
- Add additional storage volumes
- Configure multiple networks
- Set up more complex security groups
- Use the module in larger infrastructure deployments

For more advanced examples, see the other examples in the `examples/` directory. 