resource "aws_security_group" "alb" {
  name        = var.alb_security_group_name
  description = "ALB への HTTP/HTTPS 通信を許可"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "ALB からアプリケーションへの通信"
    from_port   = var.app_port
    to_port     = var.app_port
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  tags = {
    Name = var.alb_security_group_name
  }
}

resource "aws_security_group" "app" {
  name        = var.app_security_group_name
  description = "ALB からのアプリケーション通信のみ許可"
  vpc_id      = var.vpc_id

  ingress {
    description     = "ALB からの通信"
    from_port       = var.app_port
    to_port         = var.app_port
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "外部 API・AWS サービスへの送信通信"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.app_security_group_name
  }
}

resource "aws_security_group" "db" {
  name        = var.db_security_group_name
  description = "アプリケーションからの MySQL 通信のみ許可"
  vpc_id      = var.vpc_id

  ingress {
    description     = "アプリケーションからの MySQL 通信"
    from_port       = var.db_port
    to_port         = var.db_port
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  tags = {
    Name = var.db_security_group_name
  }
}
