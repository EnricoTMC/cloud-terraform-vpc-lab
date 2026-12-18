resource "aws_security_group" "web" {
  name        = "${var.name_prefix}-sg-web"
  description = "Permite tráfego HTTPS/HTTP de entrada para camada web pública."
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.name_prefix}-sg-web"
  }
}

resource "aws_vpc_security_group_ingress_rule" "web_https" {
  security_group_id = aws_security_group.web.id
  description       = "HTTPS público"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "web_http" {
  security_group_id = aws_security_group.web.id
  description       = "HTTP público (redirecionamento para HTTPS)"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "web_all_out" {
  security_group_id = aws_security_group.web.id
  description       = "Saída liberada para atualizações e integração"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_security_group" "admin" {
  name        = "${var.name_prefix}-sg-admin"
  description = "Acesso SSH restrito exclusivamente ao IP administrativo (menor privilégio)."
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.name_prefix}-sg-admin"
  }
}

resource "aws_vpc_security_group_ingress_rule" "admin_ssh" {
  security_group_id = aws_security_group.admin.id
  description       = "SSH restrito ao CIDR administrativo"
  cidr_ipv4         = var.admin_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "admin_all_out" {
  security_group_id = aws_security_group.admin.id
  description       = "Saída liberada"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_security_group" "private_app" {
  name        = "${var.name_prefix}-sg-private-app"
  description = "Camada de aplicação privada: aceita tráfego apenas oriundo do SG web."
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.name_prefix}-sg-private-app"
  }
}

resource "aws_vpc_security_group_ingress_rule" "private_app_from_web" {
  security_group_id            = aws_security_group.private_app.id
  description                  = "Porta de aplicação (8080) restrita ao Security Group web"
  referenced_security_group_id = aws_security_group.web.id
  from_port                    = 8080
  to_port                      = 8080
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "private_app_all_out" {
  security_group_id = aws_security_group.private_app.id
  description       = "Saída liberada"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
