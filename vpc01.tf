
resource "aws_vpc" "vpc01" {
  cidr_block = "10.1.0.0/16"
  tags = {
    Name = "vpc02"
  }
}

resource "aws_subnet" "vpc01" {
  vpc_id     = aws_vpc.vpc01.id
  cidr_block = "10.1.1.0/24"

  tags = {
    Name = "sub02"
  }
}