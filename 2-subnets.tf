#These are   for  public

resource "aws_subnet" "public-eu-central-1a" {
  vpc_id                  = aws_vpc.Sith-VPC.id
  cidr_block              = "10.109.1.0/24"
  availability_zone       = "eu-central-1a"
  map_public_ip_on_launch = true

  tags = {
    Name    = "public-eu-central-1a"
    Service = "Subnet-deez"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}

resource "aws_subnet" "public-eu-central-1b" {
  vpc_id            = aws_vpc.Sith-VPC.id
  cidr_block        = "10.109.2.0/24"
  availability_zone = "eu-central-1b"

  map_public_ip_on_launch = true

  tags = {
    Name    = "public-eu-central-1b"
    Service = "Subnet-deez"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}


resource "aws_subnet" "public-eu-central-1c" {
  vpc_id                  = aws_vpc.Sith-VPC.id
  cidr_block              = "10.109.3.0/24"
  availability_zone       = "eu-central-1c"
  map_public_ip_on_launch = true

  tags = {
    Name    = "public-eu-central-1c"
    Service = "Subnet-deez"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}

#these are for private
resource "aws_subnet" "private-eu-central-1a" {
  vpc_id            = aws_vpc.Sith-VPC.id
  cidr_block        = "10.109.11.0/24"
  availability_zone = "eu-central-1a"

  tags = {
    Name    = "private-eu-central-2a"
    Service = "Subnet-deez"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}

resource "aws_subnet" "private-eu-central-1b" {
  vpc_id            = aws_vpc.Sith-VPC.id
  cidr_block        = "10.109.12.0/24"
  availability_zone = "eu-central-1b"

  tags = {
    Name    = "private-eu-central-1b"
    Service = "Subnet-deez"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}


resource "aws_subnet" "private-eu-central-1c" {
  vpc_id            = aws_vpc.Sith-VPC.id
  cidr_block        = "10.109.13.0/24"
  availability_zone = "eu-central-1c"

  tags = {
    Name    = "private-eu-central-1c"
    Service = "Subnet-deez"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}