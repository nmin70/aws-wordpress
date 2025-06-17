# AWS WordPress Infrastructure

Terraform and Ansible configuration files for building a WordPress site on AWS.

## Environment
- **OS**: Amazon Linux 2023
- **Web Server**: Nginx
- **PHP**: 8.2
- **Database**: MySQL 8.0 (RDS)
- **SSL**: ACM Certificate

## Architecture
![構成図](https://github.com/user-attachments/assets/95fa7ce4-2904-468b-ac61-70a980f889fe)


- **VPC**: Multi-AZ configuration
- **EC2**: WordPress servers (2 instances behind ALB)
- **RDS**: MySQL (in private subnet)
- **ALB**: HTTPS support
- **Route53**: DNS management
- **S3**: Media file storage (wp-offload-media)

## Prerequisites
- AWS CLI configured
- Terraform installed
- Ansible installed
- Custom domain registered (managed by Route53)

## Setup

### 1. Configuration
Edit the following configuration files to match your environment.

**⚠️ Important: Be sure to change the sections marked with `# TODO: Change this` before deployment**

| File | Configuration Items |
|------|-------------------|
| `terraform/backend.tf` | S3 bucket name, AWS profile, region |
| `terraform/vpc/backend.tf` | S3 bucket name, AWS profile, region |
| `terraform/data.tf` | S3 bucket name, AWS profile, region, domain name |
| `terraform/acm.tf` | Domain name |
| `terraform/route53.tf` | Domain name |
| `terraform/s3.tf` | S3 bucket name |
| `terraform/iam.tf` | Tag name |
| `ansible/inventories/inventories.yml` | Instance IDs, region, S3 bucket name |
| `ansible/vars/secret.yml` | RDS endpoint, passwords |
| `ansible/roles/nginx/tasks/main.yml` | Domain name |
| `ansible/roles/wordpress/tasks/main.yml` | Domain name |
| `ansible/roles/nginx/files/conf.d/wordpress.conf` | Domain name |

```bash
# Check TODO sections
grep -r "# TODO: Change this" terraform/ ansible/
```

### 2. Deploy Infrastructure
```bash
# Configure AWS CLI
aws configure --profile your-aws-profile

# Clone repository
git clone https://github.com/n-has3/aws-wordpress.git
cd aws-wordpress

# Create VPC
cd terraform/vpc
terraform init
terraform plan
terraform apply

# Create other resources
cd ../
terraform init
terraform plan
terraform apply
```

### 3. Post-Deploy Setup
```bash
# Get EC2 instance IDs
aws ec2 describe-instances \
  --filters "Name=tag:Name,Values=wordpress-ec2-*" \
  --query 'Reservations[].Instances[].InstanceId' \
  --output table

# Configure inventories.yml
vim ansible/inventories/inventories.yml

# Get RDS endpoint
aws rds describe-db-instances \
  --db-instance-identifier wordpress-rds \
  --query 'DBInstances[0].Endpoint.Address' \
  --output text

# Configure secret.yml
vim ansible/vars/secret.yml
```

### 4. Deploy Application
```bash
cd ansible

# Dry run
ansible-playbook wordpress_al2023.yml -C

# Execute
ansible-playbook wordpress_al2023.yml
```

### 5. Access WordPress
Access `https://your-domain.com` in your browser and complete the WordPress setup.

## Security
- Add sensitive files to `.gitignore`
