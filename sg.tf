resource "aws_security_group" "bastion" {
  name        = "${var.project_name}-sg-bastion"
  description = "SG para instancia bastion (SSH desde internet)"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "SSH desde IP permitida"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  egress {
    description = "Todo el trafico saliente"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg-bastion"
  }
}

resource "aws_security_group" "app" {
  name        = "${var.project_name}-sg-app"
  description = "SG para instancia de aplicacion (subred privada)"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "SSH desde bastion"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion.id]
  }

  ingress {
    description     = "HTTP desde bastion"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion.id]
  }

  egress {
    description = "Todo el trafico saliente"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg-app"
  }
}

resource "aws_security_group" "db" {
  name        = "${var.project_name}-sg-db"
  description = "SG para base de datos MySQL"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "MySQL desde app server"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  egress {
    description = "Todo el trafico saliente"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg-db"
  }
}
