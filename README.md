# AWS WordPress 構築

TerraformとAnsibleを使用して、AWS上にWordPressサイトを構築するための設定ファイルです。

## 構成

- **OS**: Amazon Linux 2023
- **Webサーバー**: Nginx
- **PHP**: 8.2
- **データベース**: MySQL 8.0 (RDS)
- **SSL**: ACM (AWS Certificate Manager)

### アーキテクチャ図
![構成図](img/image.png)

- **VPC**: マルチAZ構成
- **EC2**: WordPressサーバー (ALB配下に2台)
- **RDS**: MySQL (プライベートサブネットに配置)
- **ALB**: HTTPS対応
- **Route 53**: DNS管理
- **S3**: メディアファイル保存 (wp-offload-media)

## 前提条件

- AWS CLI設定済み
- Terraformインストール済み
- Ansibleインストール済み
- カスタムドメイン取得済み (Route 53で管理)

## 構築手順

### 1. 設定ファイルの準備

- Terraform: `terraform/terraform.tfvars.example` と `terraform/vpc/terraform.tfvars.example` をコピーして `.tfvars` を作成。  
必要に応じて `terraform/backend.tf` / `terraform/vpc/backend.tf` の state バケットやプロファイルを調整。
- Ansible: `ansible/group_vars/all.example.yml` を `group_vars/all.yml` に、`ansible/vars/secret.yml.example` を `vars/secret.yml` にコピーして値を設定。
- インベントリ: [ansible/inventories/inventories.yml](ansible/inventories/inventories.yml) の `ansible_host` にEC2インスタンスIDを入力。

### 2. インフラのデプロイ (Terraform)

```bash
# AWSプロファイル設定（必要なら）
export AWS_PROFILE=your-aws-profile

# 1. VPCの作成
cd terraform/vpc
terraform init
terraform apply

# 2. その他リソースの作成
cd ../
terraform init
terraform apply
```

### 3. デプロイ後の設定

Terraformのデプロイ完了後、Ansibleの設定ファイルを更新します。

```bash
# EC2インスタンスIDの取得
aws ec2 describe-instances \
  --filters "Name=tag:Name,Values=wordpress-ec2-*" \
  --query 'Reservations[].Instances[].InstanceId' \
  --output table

# RDSエンドポイントの取得
aws rds describe-db-instances \
  --db-instance-identifier wordpress-rds \
  --query 'DBInstances[0].Endpoint.Address' \
  --output text
```

  取得した値を `ansible/inventories/inventories.yml`（インスタンスID）と `ansible/group_vars/all.yml`（RDSエンドポイント）に設定し、パスワードは `ansible/vars/secret.yml` に記入してください。

### 4. アプリケーションのデプロイ (Ansible)

```bash
cd ansible

# Dry run (実行内容の確認)
ansible-playbook wordpress_al2023.yml -C

# 実行
ansible-playbook wordpress_al2023.yml
```

### 5. WordPressへのアクセス

ブラウザで `https://your-domain.com` にアクセスし、WordPressの初期設定を完了してください。
