variable "vpc_id" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "alb_security_group_name" {
  type = string
}

variable "app_security_group_name" {
  type = string
}

variable "db_security_group_name" {
  type = string
}

variable "app_port" {
  type = number
}

variable "db_port" {
  type = number
}

variable "subnet_ids" {
  description = "Network moduleから受け取るサブネットID一覧"
  type        = list(string)
}
