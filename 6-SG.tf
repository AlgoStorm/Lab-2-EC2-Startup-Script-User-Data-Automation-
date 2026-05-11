resource "aws_security_group" "Sith-Knights-sg" {
  name        = "Sith-Knights-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.Sith-VPC.id

  tags = {
    Name = "Sith-Knights-sg"
  }
}

# resource "aws_vpc_security_group_ingress_rule" "icmp" {
#   security_group_id = aws_security_group.Sith-Knights-sg.id
#   cidr_ipv4         = "0.0.0.0/0"
#   from_port         = 80
#   ip_protocol       = "tcp"
#   to_port           = 80
# }


# resource "aws_vpc_security_group_egress_rule" "egress_for_ping" {
#   security_group_id = aws_security_group.Sith-Knights-sg.id
#   cidr_ipv4         = "0.0.0.0/0"
#   ip_protocol       = "-1" # semantically equivalent to all ports
# }


# resource "aws_vpc_security_group_ingress_rule" "allow_main-sg_ipv6" {
#   security_group_id = aws_security_group.Sith-Knights-sg.id
#   cidr_ipv6         = "::/0"
#   from_port         = 443
#   ip_protocol       = "tcp"
#   to_port           = 443
#

###########################################################################

# for web server only 
resource "aws_security_group" "web_server" {
  name        = "Revan-sg1"
  description = "Allow HTTP and SSH for web server"
  vpc_id      = aws_vpc.Sith-VPC.id

  tags = {
    Name = "web-server-ingress"
  }

ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

}

resource "aws_vpc_security_group_ingress_rule" "http-tg" {
  security_group_id = aws_security_group.web_server.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.web_server.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "egress" {
  security_group_id = aws_security_group.web_server.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

############################ SG for ping 
resource "aws_security_group" "lb-sg1" {
  name        = "lb-sg1"
  description = "Allow icmp for lb-sg1"
  vpc_id      = aws_vpc.Sith-VPC.id

  tags = {
    Name = "icmp-for-lb-sg1"
  }
}

resource "aws_vpc_security_group_ingress_rule" "lb-http" {
  security_group_id = aws_security_group.lb-sg1.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}

resource "aws_vpc_security_group_egress_rule" "egress_for_http" {
  security_group_id = aws_security_group.lb-sg1.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}