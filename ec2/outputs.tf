output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.ec2.id
}

output "instance_arn" {
  description = "ARN of the EC2 instance"
  value       = aws_instance.ec2.arn
}

output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.ec2.public_ip
}

output "private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.ec2.private_ip
}
output "ebs_volume_ids" {
  description = "List of EBS volume IDs"
  value       = [for vol in aws_ebs_volume.ebs : vol.id]
}

output "ebs_volume_details" {
  description = "Map of EBS volume details"
  value       = { for k, vol in aws_ebs_volume.ebs : k => {
    id        = vol.id
    size      = vol.size
    type      = vol.type
    encrypted = vol.encrypted
  }}
}
