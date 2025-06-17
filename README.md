# AWS WordPress Infrastructure

このプロジェクトは、AWS上にWordPressサイトを構築するためのTerraformとAnsibleの設定ファイルです。

## アーキテクチャ

- **VPC**: 専用ネットワーク（パブリック・プライベートサブネット）
- **EC2**: WordPress アプリケーションサーバー（2台、ALB配下）
- **RDS**: MySQL データベース（プライベートサブネット）
- **ALB**: Application Load Balancer（HTTPS対応）
- **Route53**: DNS管理
- **ACM**: SSL証明書
- **S3**: メディアファイル保存
- **CloudWatch**: ログ監視

## 前提条件

### 必要なツール
- AWS CLI
- Terraform
- Ansible
- Route53でのドメイン管理権限

### AWS設定
```bash
aws configure --profile your-aws-profile
```

## セットアップ手順

### 1. 設定値の変更

以下のファイルで、あなたの環境に合わせて値を変更してください：

#### Terraform関連
- `terraform/backend.tf`: S3バケット名、AWSプロファイル
- `terraform/data.tf`: S3バケット名、AWSプロファイル、ドメイン名
- `terraform/s3.tf`: S3バケット名
- `terraform/acm.tf`: ドメイン名
- `terraform/route53.tf`: ドメイン名
- `terraform/vpc/backend.tf`: S3バケット名、AWSプロファイル

#### Ansible関連
- `ansible/ansible.cfg`: AWSプロファイル
- `ansible/inventories/inventories.yml`: EC2インスタンスID、S3バケット名
- `ansible/roles/mysql/vars/secret.yml`: RDSエンドポイント
- `ansible/roles/nginx/files/conf.d/wordpress.conf`: ドメイン名

### 2. 変更が必要な値

| 設定項目 | 現在の値 | 変更先の例 |
|---------|---------|-----------|
| Terraformステートバケット | `your-terraform-state-bucket` | `mycompany-terraform-state` |
| WordPressメディアバケット | `your-wordpress-media-bucket` | `mycompany-wordpress-media` |
| Ansibleバケット | `your-ansible-ssm-bucket` | `mycompany-ansible-ssm` |
| AWSプロファイル | `your-aws-profile` | `production` |
| ドメイン名 | `your-domain.com` | `example.com` |
| プロジェクト名 | `your-project-name` | `mycompany-wordpress` |

### 3. インフラストラクチャのデプロイ

```bash
# VPCの作成
cd terraform/vpc
terraform init
terraform plan
terraform apply

# メインリソースの作成
cd ../
terraform init
terraform plan
terraform apply
```

### 4. アプリケーションのデプロイ

```bash
cd ansible

# インスタンスIDを取得してinventoriesファイルを更新
aws ec2 describe-instances --filters "Name=tag:Name,Values=wordpress-ec2-*" --query 'Reservations[].Instances[].InstanceId'

# WordPressのデプロイ
ansible-playbook wordpress_al2023.yml
```

## セキュリティ設定

### 重要な設定事項

1. **パスワード変更**
   - `ansible/roles/mysql/vars/secret.yml`のパスワードを変更
   - AWS Secrets Managerの値も更新

2. **S3バケット名**
   - 全てのS3バケット名をユニークな値に変更

3. **ドメイン設定**
   - Route53でドメインを管理
   - ACM証明書の検証を完了

## ディレクトリ構成

```
├── terraform/           # インフラストラクチャ定義
│   ├── vpc/             # VPC関連リソース
│   ├── *.tf             # その他のAWSリソース
├── ansible/             # アプリケーション設定
│   ├── roles/           # Ansibleロール
│   └── inventories/     # インベントリファイル
└── README.md
```

## トラブルシューティング

### よくある問題

1. **S3バケット名の重複**
   - 全世界でユニークなバケット名を設定してください

2. **ドメイン検証の失敗**
   - Route53でドメインが管理されていることを確認
   - DNS伝播に時間がかかる場合があります

3. **RDS接続エラー**
   - セキュリティグループの設定を確認
   - RDSエンドポイントが正しいか確認

## ライセンス

MIT License

## 注意事項

- このプロジェクトはAWS料金が発生します
- 不要な場合は`terraform destroy`でリソースを削除してください
- パスワードなどの機密情報は適切に管理してください
