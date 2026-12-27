variable "project" {
  description = "プロジェクト名（共通タグ）"
  type        = string
}

variable "environment" {
  description = "環境名（共通タグ）"
  type        = string
}

variable "aws_region" {
  description = "AWS リージョン"
  type        = string
}

variable "vpc_name" {
  description = "VPC 名"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC の IPv4 CIDR"
  type        = string
}

variable "subnets" {
  description = "サブネット定義。map のキーを各サブネットの識別子として使用する"
  type = map(object({
    name              = string
    cidr_block        = string
    availability_zone = string
    type              = string
  }))
}

variable "igw_name" {
  description = "インターネットゲートウェイ名"
  type        = string
}

variable "public_route_table_name" {
  description = "パブリック用ルートテーブル名"
  type        = string
}

variable "app_route_tables" {
  description = "アプリケーション用ルートテーブルと関連付け先"
  type = map(object({
    name       = string
    subnet_key = string
    nat_key    = string
  }))
}

variable "db_route_table_name" {
  description = "DB 用ルートテーブル名"
  type        = string
}

variable "nat_gateways" {
  description = "NAT ゲートウェイ定義"
  type = map(object({
    name       = string
    subnet_key = string
  }))
}

variable "s3_endpoint_name" {
  description = "S3 ゲートウェイ型 VPC エンドポイント名"
  type        = string
}

variable "alb_security_group_name" {
  description = "ALB 用セキュリティグループ名"
  type        = string
}

variable "app_security_group_name" {
  description = "アプリケーション用セキュリティグループ名"
  type        = string
}

variable "db_security_group_name" {
  description = "DB 用セキュリティグループ名"
  type        = string
}

variable "app_port" {
  description = "アプリケーションの待受ポート"
  type        = number
}

variable "db_port" {
  description = "DB の待受ポート"
  type        = number
}
