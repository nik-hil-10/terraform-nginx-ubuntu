# 5. Output the public IP of the instance after provisioning
output "instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.nginx_server.public_ip
}