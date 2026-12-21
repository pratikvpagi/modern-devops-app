output "instance_id" {
  description = "The ID of the imported EC2 instance"
  value       = aws_instance.app_server.id
}

output "instance_public_ip" {
  description = "Public IPv4 address of the EC2 instance"
  value       = aws_instance.app_server.public_ip
}

output "api_docs_url" {
  description = "FastAPI Swagger docs URL"
  value       = "http://${aws_instance.app_server.public_ip}:8000/docs"
}
