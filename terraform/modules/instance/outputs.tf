output "public_ip" {
  value = aws_instance.test-instance.*.public_ip
}

output "instance-id"{
  value = aws_instance.test_instance.id
}

output "availability-zone"{
  value = aws_instance.test_instance.availability_zone
}