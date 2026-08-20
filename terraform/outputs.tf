output "web_server_public_ip" {
  description = "Public IP address of the TravelMemory web server"
  value       = aws_instance.web.public_ip
}

output "web_server_private_ip" {
  description = "Private IP address of the TravelMemory web server"
  value       = aws_instance.web.private_ip
}

output "database_private_ip" {
  description = "Private IP address of the TravelMemory database server"
  value       = aws_instance.database.private_ip
}

output "vpc_id" {
  description = "TravelMemory VPC ID"
  value       = aws_vpc.main.id
}

output "web_instance_id" {
  description = "TravelMemory web server instance ID"
  value       = aws_instance.web.id
}

output "database_instance_id" {
  description = "TravelMemory database server instance ID"
  value       = aws_instance.database.id
}