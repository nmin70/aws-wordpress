# AWS WordPress Infrastructure

AWS上にWordPressサイトを構築するためのTerraformとAnsibleの設定ファイルです。

## Environment
- **OS**: Amazon Linux 2023
- **Web Server**: Nginx
- **PHP**: 8.2
- **Database**: MySQL 8.0 (RDS)
- **SSL**: ACM証明書

## Architecture
- **VPC**: マルチAZ構成
- **EC2**: WordPress サーバー（2台、ALB配下）
- **RDS**: MySQL（プライベートサブネット）
- **ALB**: HTTPS対応
- **Route53**: DNS管理
- **S3**: メディアファイル保存（wp-offload-media）

## Prerequisites
- AWS CLI設定済み
- Terraform インストール済み
- Ansible インストール済み
- 独自ドメイン取得済み（Route53管理）

## Setup

### 1. Configuration
以下の設定ファイルを編集して、あなたの環境に合わせてください。
| ファイル | 設定項目 |
|---------|---------|
| `terraform/backend.tf` | S3バケット名、AWSプロファイル |
| `terraform/vpc/backend.tf` | VPC名、AWSプロファイル |
| `terraform/data.tf` | ドメイン名 |
| `terraform/s3.tf` | S3バケット名 |
| `ansible/ansible.cfg` | AWSプロファイル |
| `ansible/vars/secret.yml` | RDSエンドポイント、パスワード |

### 2. Deploy Infrastructure
```bash
# AWS CLI設定
aws configure --profile your-aws-profile

# リポジトリクローン
git clone https://github.com/n-has3/aws-wordpress.git
cd aws-wordpress

# VPC作成
cd terraform/vpc
terraform init
terraform plan
terraform apply

# その他リソース作成
cd ../
terraform init
terraform plan
terraform apply
```

### 3. Post-Deploy Setup
```bash
# EC2インスタンスIDを取得
aws ec2 describe-instances \
  --filters "Name=tag:Name,Values=wordpress-ec2-*" \
  --query 'Reservations[].Instances[].InstanceId' \
  --output table

# inventories.ymlに設定
vim ansible/inventories/inventories.yml

# RDSエンドポイント取得
aws rds describe-db-instances \
  --db-instance-identifier wordpress-rds \
  --query 'DBInstances[0].Endpoint.Address' \
  --output text

# secret.ymlに設定
vim ansible/vars/secret.yml
```

### 4. Deploy Application
```bash
cd ansible

# dry-run
ansible-playbook wordpress_al2023.yml -C

# 実行
ansible-playbook wordpress_al2023.yml
```

### 5. Access WordPress
ブラウザで `http://your-domain.com` にアクセスし、WordPressのセットアップを完了してください。


## Security
- 機密情報ファイルは、`.gitignore` に追加
- 本番環境では強力なパスワードに変更

## Notes
- AWS料金が発生します
- 不要時は `terraform destroy` でリソース削除
- 機密情報は適切に管理してください
