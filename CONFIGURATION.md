# 設定値変更一覧

このファイルは、プロジェクトをあなたの環境で利用するために変更が必要な設定値をまとめています。

## 必須変更項目

### 1. S3バケット名（全世界でユニーク）

| ファイル | 設定項目 | 現在の値 | 変更先 |
|---------|---------|---------|--------|
| `terraform/backend.tf` | Terraformステートバケット | `your-terraform-state-bucket` | あなた独自のバケット名 |
| `terraform/data.tf` | Terraformステートバケット | `your-terraform-state-bucket` | 上記と同じ値 |
| `terraform/vpc/backend.tf` | Terraformステートバケット | `your-terraform-state-bucket` | 上記と同じ値 |
| `terraform/s3.tf` | WordPressメディアバケット | `your-wordpress-media-bucket` | あなた独自のバケット名 |
| `ansible/inventories/inventories.yml` | Ansible SSMバケット | `your-ansible-ssm-bucket` | あなた独自のバケット名 |

### 2. AWSプロファイル名

| ファイル | 設定項目 | 現在の値 | 変更先 |
|---------|---------|---------|--------|
| `terraform/backend.tf` | AWSプロファイル | `your-aws-profile` | あなたのAWSプロファイル名 |
| `terraform/data.tf` | AWSプロファイル | `your-aws-profile` | 上記と同じ値 |
| `terraform/vpc/backend.tf` | AWSプロファイル | `your-aws-profile` | 上記と同じ値 |
| `ansible/ansible.cfg` | AWSプロファイル | `your-aws-profile` | 上記と同じ値 |

### 3. ドメイン名

| ファイル | 設定項目 | 現在の値 | 変更先 |
|---------|---------|---------|--------|
| `terraform/data.tf` | Route53ホストゾーン | `your-domain.com` | あなたのドメイン名 |
| `terraform/acm.tf` | ACM証明書ドメイン | `your-domain.com` | 上記と同じ値 |
| `terraform/route53.tf` | Aレコード | `your-domain.com` | 上記と同じ値 |
| `ansible/roles/nginx/files/conf.d/wordpress.conf` | server_name | `your-domain.com` | 上記と同じ値 |

### 4. プロジェクト名

| ファイル | 設定項目 | 現在の値 | 変更先 |
|---------|---------|---------|--------|
| `terraform/backend.tf` | プロジェクトタグ | `your-project-name` | あなたのプロジェクト名 |
| `terraform/vpc/backend.tf` | プロジェクトタグ | `your-project-name` | 上記と同じ値 |
| `terraform/vpc/vpc_subnet.tf.tf` | プロジェクトタグ | `your-project-name` | 上記と同じ値 |

## デプロイ後に変更が必要な項目

### 5. EC2インスタンスID（Terraform apply後に取得）

| ファイル | 設定項目 | 現在の値 | 変更先 |
|---------|---------|---------|--------|
| `ansible/inventories/inventories.yml` | wordpress-1 | `your-instance-id-1` | 実際のインスタンスID |
| `ansible/inventories/inventories.yml` | wordpress-2 | `your-instance-id-2` | 実際のインスタンスID |

**取得方法:**
```bash
aws ec2 describe-instances --filters "Name=tag:Name,Values=wordpress-ec2-*" --query 'Reservations[].Instances[].InstanceId' --output table
```

### 6. RDSエンドポイント（Terraform apply後に取得）

| ファイル | 設定項目 | 現在の値 | 変更先 |
|---------|---------|---------|--------|
| `ansible/roles/mysql/vars/secret.yml` | rds_db_endpoint | `your-rds-endpoint.region.rds.amazonaws.com` | 実際のRDSエンドポイント |

**取得方法:**
```bash
aws rds describe-db-instances --db-instance-identifier wordpress-rds --query 'DBInstances[0].Endpoint.Address' --output text
```

### 7. Webディレクトリパス

| ファイル | 設定項目 | 現在の値 | 変更先 |
|---------|---------|---------|--------|
| `ansible/roles/nginx/tasks/main.yml` | Webディレクトリ | `/var/www/your-domain` | `/var/www/yourdomain` (ドットを除く) |
| `ansible/roles/nginx/files/conf.d/wordpress.conf` | document root | `/var/www/your-domain` | 上記と同じ値 |
| `ansible/roles/wordpress/tasks/main.yml` | WordPressディレクトリ | `/var/www/your-domain` | 上記と同じ値 |

## セキュリティ関連の変更推奨項目

### 8. パスワード（本番環境では必ず変更）

| ファイル | 設定項目 | 現在の値 | 推奨変更 |
|---------|---------|---------|---------|
| `ansible/roles/mysql/vars/secret.yml` | rds_db_password | `dummypassword` | 強力なパスワード |
| `ansible/roles/mysql/vars/secret.yml` | rds_wp_password | `dummypassword` | 強力なパスワード |
| `terraform/secret_manager.tf` | password | `dummypassword` | 強力なパスワード |

## チェックリスト

デプロイ前に以下を確認してください：

- [ ] 全てのS3バケット名が変更されている
- [ ] AWSプロファイルが設定されている
- [ ] ドメイン名が変更されている
- [ ] Route53でドメインを管理している
- [ ] AWS CLIが設定されている
- [ ] Terraformがインストールされている
- [ ] Ansibleがインストールされている

デプロイ後に以下を確認してください：

- [ ] EC2インスタンスIDが更新されている
- [ ] RDSエンドポイントが更新されている
- [ ] パスワードが変更されている（本番環境）
