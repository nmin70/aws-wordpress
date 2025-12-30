# AWS WordPress 構築

TerraformとAnsibleを使用して、AWS上にWordPressサイトを構築するための設定ファイルです。

## 構成

- **OS**: Amazon Linux 2023
- **Webサーバー**: Nginx
- **PHP**: 8.2
- **データベース**: MySQL 8.0 (RDS)
- **SSL**: ACM (AWS Certificate Manager)

### アーキテクチャ図
![構成図](https://github.com/user-attachments/assets/95fa7ce4-2904-468b-ac61-70a980f889fe)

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

### 1. 設定ファイルの編集

環境に合わせて、以下の設定ファイルを編集します。
**⚠️ 重要: `# TODO: Change this` と記載された箇所をデプロイ前に必ず変更してください。**

| ファイル | 設定項目 |
|:---|:---|
| `terraform/backend.tf` | S3バケット名, AWSプロファイル, リージョン |
| `terraform/vpc/backend.tf` | S3バケット名, AWSプロファイル, リージョン |
| `terraform/data.tf` | S3バケット名, AWSプロファイル, リージョン, ドメイン名 |
| `terraform/acm.tf` | ドメイン名 |
| `terraform/route53.tf` | ドメイン名 |
| `terraform/s3.tf` | S3バケット名 |
| `terraform/iam.tf` | タグ名 |
| `ansible/inventories/inventories.yml` | インスタンスID, リージョン, S3バケット名 |
| `ansible/vars/secret.yml` | RDSエンドポイント, 各種パスワード |
| `ansible/roles/nginx/tasks/main.yml` | ドメイン名 |
| `ansible/roles/wordpress/tasks/main.yml` | ドメイン名 |
| `ansible/roles/nginx/files/conf.d/wordpress.conf` | ドメイン名 |

```bash
# 変更が必要な箇所を検索
grep -r "# TODO: Change this" terraform/ ansible/
```

### 2. インフラのデプロイ (Terraform)

```bash
# AWSプロファイル設定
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

取得した値を `ansible/inventories/inventories.yml` と `ansible/vars/secret.yml` に設定してください。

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

## セキュリティ

パスワードなどの機密情報を含むファイルは、`.gitignore`に追加してリポジトリにコミットしないように注意してください。
