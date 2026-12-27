# VPC
resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}

# サブネットは map の各要素を使ってまとめて作成する
resource "aws_subnet" "this" {
  for_each = var.subnets

  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = each.value.type == "public"

  tags = {
    Name = each.value.name
    Type = each.value.type
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = var.igw_name
  }
}

# NAT ゲートウェイごとに Elastic IP を割り当てる
resource "aws_eip" "nat" {
  for_each = var.nat_gateways
  domain   = "vpc"

  tags = {
    Name = "${each.value.name}-eip"
  }
}

resource "aws_nat_gateway" "this" {
  for_each = var.nat_gateways

  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = aws_subnet.this[each.value.subnet_key].id
  depends_on    = [aws_internet_gateway.this]

  tags = {
    Name = each.value.name
  }
}

# パブリックサブネット用ルートテーブル
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = var.public_route_table_name
  }
}

resource "aws_route" "public_default" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

resource "aws_route_table_association" "public" {
  for_each = {
    for key, subnet in var.subnets : key => subnet
    if subnet.type == "public"
  }

  subnet_id      = aws_subnet.this[each.key].id
  route_table_id = aws_route_table.public.id
}

# アプリケーション用は AZ ごとにルートテーブルと NAT を分ける
resource "aws_route_table" "app" {
  for_each = var.app_route_tables
  vpc_id   = aws_vpc.this.id

  tags = {
    Name = each.value.name
  }
}

resource "aws_route" "app_default" {
  for_each = var.app_route_tables

  route_table_id         = aws_route_table.app[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.this[each.value.nat_key].id
}

resource "aws_route_table_association" "app" {
  for_each = var.app_route_tables

  subnet_id      = aws_subnet.this[each.value.subnet_key].id
  route_table_id = aws_route_table.app[each.key].id
}

# DB 用ルートテーブルには VPC 内通信以外の経路を設定しない
resource "aws_route_table" "db" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = var.db_route_table_name
  }
}

resource "aws_route_table_association" "db" {
  for_each = {
    for key, subnet in var.subnets : key => subnet
    if subnet.type == "db"
  }

  subnet_id      = aws_subnet.this[each.key].id
  route_table_id = aws_route_table.db.id
}

# S3 へのアクセスは NAT ゲートウェイを経由させない
data "aws_region" "current" {}

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.this.id
  service_name      = "com.amazonaws.${data.aws_region.current.name}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [for route_table in aws_route_table.app : route_table.id]

  tags = {
    Name = var.s3_endpoint_name
  }
}
