
resource "aws_instance" "ec2" {
  ami                         = "ami-02b8269d5e85954ef"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.vpc.id
  associate_public_ip_address = true

  tags = {
    Name = "ec2 machine"
  }
}
resource "aws_instance" "Ec2" {
  ami                         = "ami-02b8269d5e85954ef"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.vpc01.id
  associate_public_ip_address = true

  tags = {
    Name = "ec2 machine01"
  }
}