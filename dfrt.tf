
resource "aws_default_route_table" "dfrt" {
  default_route_table_id = aws_vpc.vpc.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  route {
    cidr_block = "10.1.0.0/16"
    gateway_id = aws_vpc_peering_connection.peer.id
  }

  tags = {
    Name = "dfrt01"
  }
}


resource "aws_default_route_table" "dfrt01" {
  default_route_table_id = aws_vpc.vpc01.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw1.id
  }

  route {
    cidr_block = "10.0.0.0/16"
    gateway_id = aws_vpc_peering_connection.peer.id
  }

  tags = {
    Name = "dfrt02"
  }
}