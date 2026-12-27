# 他のモジュールから VPC ID を参照できるようにする
output "vpc_id" {
  value = aws_vpc.this.id
}

# サブネット ID を map で返す（例：public_a、app_a、db_a）
output "subnet_ids" {
  value = {
    for key, subnet in aws_subnet.this : key => subnet.id
  }
}
