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

1. Terraform の変数ファイルを作成し、任意の値に設定します。

```bash
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
cp terraform/vpc/terraform.tfvars.example terraform/vpc/terraform.tfvars
# 編集: terraform/terraform.tfvars の domain, aws_profile, project_tag などを設定
```

2. リモートステートを使う場合は `terraform/backend.tf` / `terraform/vpc/backend.tf` を確認してください。

3. Ansible 側の `inventory` / `secret` は手動で準備する必要はありません。  
   `terraform apply` 実行時に以下が自動生成されます（通常は編集不要）。

   - `ansible/inventories/inventories.yml`
   - `ansible/vars/secret.yml`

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

Terraform の `apply` 実行後、以下のファイルが自動生成されます（通常は編集不要です）：

- `ansible/inventories/inventories.yml`
- `ansible/vars/secret.yml`

必要があれば生成ファイルの内容を確認してください。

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
