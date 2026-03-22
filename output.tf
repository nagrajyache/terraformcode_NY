output "ec2_instance_ids" {
  description = "The instance IDs of all EC2 instances"
  value       = { for k, v in module.ec2 : k => v.instance_id }
}

output "ec2_public_ips" {
  description = "The public IPs of all EC2 instances"
  value       = { for k, v in module.ec2 : k => v.public_ip }
}
