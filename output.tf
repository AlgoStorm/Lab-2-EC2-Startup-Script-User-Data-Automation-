# Output the public IP so you can easily access the website
output "website_url" {
  value = "http://${aws_instance.web_server.public_ip}"
}

output "instance_id" {
  value = aws_instance.web_server.id
}