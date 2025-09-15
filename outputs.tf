output "instance_id" {
  value       = aws_instance.strapi.id
  description = "EC2 instance id running Strapi"
}

output "strapi_url" {
  value       = "http://${aws_instance.strapi.public_ip}:1337"
  description = "URL to access Strapi (http)"
}

output "ssh_command" {
  value       = "ssh -i 'D:\\Strapi-Docker-Terraform\\nvkp-1.pem' ubuntu@${aws_instance.strapi.public_ip}"
  description = "SSH command to connect to the instance"
}

