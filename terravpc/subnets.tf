resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.maineliasvpc.id
  cidr_block = "10.10.1.0/24"

  tags = {
    Name = "public"
  }
}


resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.maineliasvpc.id
  cidr_block = "10.10.2.0/24"

  tags = {
    Name = "private"
  }
}