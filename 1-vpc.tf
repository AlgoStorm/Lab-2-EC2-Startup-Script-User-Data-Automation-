# VPC resource
# This creates the virtual private cloud
resource "aws_vpc" "Sith-VPC" {

  cidr_block = "10.109.0.0/16"


  tags = {
    Name    = "SithSaturday-VPC"
    Service = "VPC"
    Owner   = "Darth Revan"
    Planet  = "Koraban"
  }

  enable_dns_support = true

  enable_dns_hostnames = true

}