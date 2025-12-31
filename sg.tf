resource "aws_default_security_group" "default" {
  vpc_id = aws_vpc.vpc.id 

  # Allow all inbound (ingress) traffic
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # Semantically equivalent to 'all' protocols
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all inbound IPv4 traffic"
  }
   

  # Allow all outbound (egress) traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound IPv4 traffic"
  }
  
  tags = {
    Name = "SG01"
  }
} 

resource "aws_default_security_group" "dfrt" {
  vpc_id = aws_vpc.vpc01.id 

  # Allow all inbound (ingress) traffic
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # Semantically equivalent to 'all' protocols
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all inbound IPv4 traffic"
  }
   

  # Allow all outbound (egress) traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound IPv4 traffic"
  }
  
  tags = {
    Name = "SG02"
  }
} 