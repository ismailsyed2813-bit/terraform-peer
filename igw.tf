resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "igw01"
  }
}

resource "aws_internet_gateway" "gw1" {
  vpc_id = aws_vpc.vpc01.id

  tags = {
    Name = "igw02"
  }
}