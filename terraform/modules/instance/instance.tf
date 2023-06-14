resource "aws_instance" "test_instance" {
  ami           = var.ami_id
  instance_type = "t2.micro"
  key_name      = var.key_name
  tags = {
    Name = "syne-instance"
  }
}