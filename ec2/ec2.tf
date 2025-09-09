# EC2 creation
resource "aws_instance" "ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids
  key_name               = var.key_name
  associate_public_ip_address = var.enable_public_ip

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    delete_on_termination = var.root_delete_on_termination
    encrypted             = true
    tags                  = merge(var.tags, var.root_volume_tags, { Name = "${var.name}-root" })
  }
  

  user_data = var.user_data

  iam_instance_profile = var.iam_instance_profile

  tags = merge(var.tags, { Name = var.name })
  
}

# EBS Volume creation
resource "aws_ebs_volume" "ebs" {
  count = length(var.ebs_volumes)
  
  availability_zone = aws_instance.ec2.availability_zone
  size              = var.ebs_volumes[count.index].size
  type              = lookup(var.ebs_volumes[count.index], "type", "gp3")
  encrypted         = lookup(var.ebs_volumes[count.index], "encrypted", true)
  iops              = lookup(var.ebs_volumes[count.index], "iops", null)
  throughput        = lookup(var.ebs_volumes[count.index], "throughput", null)
  
  tags = merge(
  var.tags,
  lookup(var.ebs_volumes[count.index], "tags", {}),
  { Name = "${var.name}-ebs-${count.index}" }
)

}

# Attach EBS to EC2
resource "aws_volume_attachment" "ebs_attachment" {
  count = length(var.ebs_volumes)
  
  device_name  = var.ebs_volumes[count.index].device_name
  volume_id    = aws_ebs_volume.ebs[count.index].id
  instance_id  = aws_instance.ec2.id
  
  # To prevent errors when trying to delete instances before detaching volumes
  skip_destroy = var.ebs_skip_destroy
}
