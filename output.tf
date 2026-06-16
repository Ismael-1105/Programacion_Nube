output "vpc_id" {
  description = "ID de la VPC creada"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR block de la VPC creada"
  value       = aws_vpc.main.cidr_block
}

output "internet_gateway_id" {
  description = "ID del Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "nat_gateway_id" {
  description = "ID del NAT Gateway"
  value       = aws_nat_gateway.main.id
}

output "nat_gateway_eip" {
  description = "Elastic IP del NAT Gateway"
  value       = aws_eip.nat.public_ip
}

output "bastion_public_ip" {
  description = "IP publica de la instancia bastion"
  value       = aws_instance.bastion.public_ip
}

output "bastion_public_dns" {
  description = "DNS publico de la instancia bastion"
  value       = aws_instance.bastion.public_dns
}

output "app_private_ip" {
  description = "IP privada de la instancia de aplicacion"
  value       = aws_instance.app.private_ip
}

output "db_endpoint" {
  description = "Endpoint completo de la base de datos RDS"
  value       = aws_db_instance.main.endpoint
}

output "db_address" {
  description = "Direccion (hostname) de la base de datos RDS"
  value       = aws_db_instance.main.address
}

output "db_port" {
  description = "Puerto de la base de datos RDS"
  value       = aws_db_instance.main.port
}

output "ssh_private_key_pem" {
  description = "Llave privada SSH generada (guardala como .pem y chmod 400)"
  value       = tls_private_key.ssh.private_key_pem
  sensitive   = true
}

output "ssh_key_name" {
  description = "Nombre del key pair en AWS"
  value       = aws_key_pair.main.key_name
}
