/*resource "aws_instance" "test-instance" {
  count         = var.count_number == 2 ? 2 : 1
  ami           = var.ami_id
  instance_type = "t2.micro"
  tags = {
    Name = "terraform-testing"
  }
  #key_name  = aws_key_pair.test-key.key_name
  user_data = file("install-webserver.sh")
}
/*
resource "aws_key_pair" "test-key" {
  key_name   = "syne-server-key"
  public_key = file("/home/ubuntu/.ssh/id_rsa.pub")
}

*//*

resource "aws_instance" "test_instance1" {
  for_each = {
    "EC2-1" = "t2.micro"
    "EC2-2" = "t2.nano"
    "EC2-3" = "t1.micro"
  }
  ami           = var.ami_id
  instance_type = each.value
  key_name      = var.keyName == "ppk-key-aws" ? "ppk-key-aws" : null
  tags = {
    Name = "syne-instance-${each.key}"
  }
}
*/


module "create-instance"{
  source = "./modules/instances"
  ami_id = "ami-0574da719dca65348"
  key_name = "test-key"
}
module "create-ebs"{
  source = "./modules/ebs"
  volumesize = 1
  availabilty-zone = module.crete-instance.availabilty-zone
  instance-id = module.create-instance.instance-id
  dependes_on = [module.create-instance]
}
output "public_ip" {
  value = module.create-instance.public_ip
}
