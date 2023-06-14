resource "aws_ebs_volume" "test-volume" {
  availability_zone = var.availability_zone
  size              = var.volumesize

  tags = {
    Name = "syne-volume"
  }
}

resource "aws_volume_attachment" "ebs_attachment" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.test-volume.id
  instance_id = var.instance-id
}