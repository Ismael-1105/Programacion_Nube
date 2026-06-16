variable "aws_region" {
  description = "Region de infraestructura"
  type        = string
  default     = "us-east-1"
}

variable "aws_key_profile" {
  description = "Perfil de aws CLI para auth"
  type        = string
  default     = "prn-terraform"
}

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "prnterraform"
}

variable "vpc_cidr" {
  description = "CIDR block para la VPC"
  type        = string
  default     = "8.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block para la subred publica"
  type        = string
  default     = "8.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block para la subred privada (aplicacion)"
  type        = string
  default     = "8.0.0.0/24"
}

variable "private_subnet2_cidr" {
  description = "CIDR block para la segunda subred privada (DB)"
  type        = string
  default     = "8.0.2.0/24"
}

variable "availability_zone" {
  description = "Zona de disponibilidad principal"
  type        = string
  default     = "us-east-1a"
}

variable "availability_zone2" {
  description = "Zona de disponibilidad secundaria"
  type        = string
  default     = "us-east-1b"
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t2.micro"
}

variable "allowed_ssh_cidr" {
  description = "CIDR permitido para SSH al bastion (usa tu IP publica para mayor seguridad)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "db_username" {
  description = "Usuario maestro de la base de datos"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Contrasena del usuario maestro de la BD"
  type        = string
  sensitive   = true
  default     = "Password123!"
}

variable "db_name" {
  description = "Nombre de la base de datos inicial"
  type        = string
  default     = "appdb"
}

variable "db_instance_class" {
  description = "Clase de instancia RDS"
  type        = string
  default     = "db.t3.micro"
}
