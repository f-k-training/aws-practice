terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  # この provider を通じて作成するタグ対応リソースに共通タグを付ける
  default_tags {
    tags = {
      Project = var.project
      Env     = var.environment
    }
  }
}

# ネットワーク関連のリソースを作成する
module "network" {
  source = "../../modules/network"

  vpc_name                = var.vpc_name
  vpc_cidr                = var.vpc_cidr
  subnets                 = var.subnets
  igw_name                = var.igw_name
  public_route_table_name = var.public_route_table_name
  app_route_tables        = var.app_route_tables
  db_route_table_name     = var.db_route_table_name
  nat_gateways            = var.nat_gateways
  s3_endpoint_name        = var.s3_endpoint_name
}

# network モジュールが作成した VPC ID を security モジュールへ渡す
module "security" {
  source = "../../modules/security"

  vpc_id                   = module.network.vpc_id
  vpc_cidr                 = var.vpc_cidr
  alb_security_group_name  = var.alb_security_group_name
  app_security_group_name  = var.app_security_group_name
  db_security_group_name   = var.db_security_group_name
  app_port                 = var.app_port
  db_port                  = var.db_port
  subnet_ids               = module.network.subnet_ids
}
