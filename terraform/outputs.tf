output "instance_id" {

  value = aws_instance.node3.id
}

output "public_ip" {

  value = aws_instance.node3.public_ip
}

output "app_url" {

  value = "http://${aws_instance.node3.public_ip}:3000"
}