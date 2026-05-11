resource "aws_internet_gateway" "igw-Revan" {
  vpc_id = aws_vpc.Sith-VPC.id

  tags = {
    Name = "SithSaturday-IGW"
    Service ="IGW"
    Owner = "Darth Revan"
    Planet = "Koraban"
  }
}
