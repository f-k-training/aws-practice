variable "vpc_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "subnets" {
  type = map(object({
    name              = string
    cidr_block        = string
    availability_zone = string
    type              = string
  }))
}

variable "igw_name" {
  type = string
}

variable "public_route_table_name" {
  type = string
}

variable "app_route_tables" {
  type = map(object({
    name       = string
    subnet_key = string
    nat_key    = string
  }))
}

variable "db_route_table_name" {
  type = string
}

variable "nat_gateways" {
  type = map(object({
    name       = string
    subnet_key = string
  }))
}

variable "s3_endpoint_name" {
  type = string
}
