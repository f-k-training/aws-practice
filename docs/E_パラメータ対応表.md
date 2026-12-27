# E  パラメータシート・Terraform 変数対応表

パラメータシートの値を、Terraform のどの変数で受け取り、どのリソースに設定するかを整理する。

| パラメータシートの項目 | Terraform 変数 | 主な設定先 | 備考 |
|---|---|---|---|
| プロジェクト名 | `project` | provider の `default_tags` | `Project` タグ |
| 環境名 | `environment` | provider の `default_tags` | `Env` タグ |
| リージョン | `aws_region` | AWS provider | 東京リージョン |
| VPC 名 | `vpc_name` | `aws_vpc.this.tags.Name` | VPC の Name タグ |
| VPC CIDR | `vpc_cidr` | `aws_vpc.this.cidr_block`、ALB SG の送信元範囲 | `10.1.0.0/16` |
| サブネット一覧 | `subnets` | `aws_subnet.this` | `for_each` で6サブネットを作成 |
| インターネットゲートウェイ名 | `igw_name` | `aws_internet_gateway.this` | VPC にアタッチ |
| パブリック用ルートテーブル名 | `public_route_table_name` | `aws_route_table.public` | 2つのパブリックサブネットに関連付け |
| アプリケーション用ルートテーブル | `app_route_tables` | `aws_route_table.app`、`aws_route.app_default`、関連付け | AZ ごとに NAT ゲートウェイへ接続 |
| DB 用ルートテーブル名 | `db_route_table_name` | `aws_route_table.db` | DB サブネットに関連付け |
| NAT ゲートウェイ一覧 | `nat_gateways` | `aws_eip.nat`、`aws_nat_gateway.this` | AZ ごとに1つずつ |
| S3 VPC エンドポイント名 | `s3_endpoint_name` | `aws_vpc_endpoint.s3` | ゲートウェイ型 |
| ALB セキュリティグループ名 | `alb_security_group_name` | `aws_security_group.alb` | HTTP/HTTPS を許可 |
| アプリケーション SG 名 | `app_security_group_name` | `aws_security_group.app` | ALB SG からのアプリ通信を許可 |
| DB SG 名 | `db_security_group_name` | `aws_security_group.db` | アプリ SG からの MySQL 通信を許可 |
| アプリケーション待受ポート | `app_port` | ALB SG・アプリ SG | 8080 |
| DB 待受ポート | `db_port` | DB SG | 3306 |

## 補足

- 変数に渡す具体的な値は `terraform/envs/prod/terraform.tfvars.example` に記載する。
- ルートテーブルの関連付けや経路など、設計上の固定値はモジュール内のリソース定義に記載している。
- 管理画面の接続元制限（本社グローバル IP）は、公開 EC サイト向け ALB の SG 全体を制限する値ではない。管理画面専用の経路・アクセス制御方式を設計書側で確定したうえで、別途実装対象にする。
