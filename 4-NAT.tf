resource "aws_eip" "nat-Revan" {

  tags = {
    Name = "nat-Revan"
  }
}

resource "aws_nat_gateway" "nat-Revan" {
  allocation_id = aws_eip.nat-Revan.id
  subnet_id     = aws_subnet.public-eu-central-1a.id

  tags = {
    Name = "nat-Revan"
  }

  depends_on = [aws_internet_gateway.igw-Revan]
}