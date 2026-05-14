output "ec2_public_ip" {
  value = [
    for instance in aws_instance.myec2instance : instance.public_ip
  ]
}
