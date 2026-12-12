resource "aws_instance" "example" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = "t3.small"
  count = 3
  tags = {
    Name = "HelloWorld"
  }
}


