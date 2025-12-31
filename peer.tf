
resource "aws_vpc_peering_connection" "peer" {
  vpc_id      = aws_vpc.vpc01.id
  peer_vpc_id = aws_vpc.vpc.id
  auto_accept = true

  tags = {
    Name = "vpc-a-to-vpc-b"
  }
}