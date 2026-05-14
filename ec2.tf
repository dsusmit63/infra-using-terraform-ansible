# keypair
resource "aws_key_pair" "mykeypair" {
  key_name = "my-ec2-key"
  public_key = file("my-ec2-key.pub")
}
# vpc
resource "aws_default_vpc" "mydefaultvpc" {
  tags = {
    Name = "Default VPC"
  }
}
# security group
resource "aws_security_group" "mysecuritygroup" {
  name = "my-ansible-security-group"
  description = "My ec2 instance security group"
  vpc_id = aws_default_vpc.mydefaultvpc.id
  tags = {
    Name = "My EC2 Security Group"
  }
}
# inbound rule - SSH
resource "aws_vpc_security_group_ingress_rule" "myingressrulessh" {
  security_group_id = aws_security_group.mysecuritygroup.id
  cidr_ipv4 = "0.0.0.0/0"
  from_port = 22
  ip_protocol = "tcp"
  to_port = 22
}
# inbound rule - HTTP
resource "aws_vpc_security_group_ingress_rule" "myingressrulehttp" {
  security_group_id = aws_security_group.mysecuritygroup.id
  cidr_ipv4 = "0.0.0.0/0"
  from_port = 80
  ip_protocol = "tcp"
  to_port = 80
}
# inbound rule - HTTPS
resource "aws_vpc_security_group_ingress_rule" "myingressrulehttps" {
  security_group_id = aws_security_group.mysecuritygroup.id
  cidr_ipv4 = "0.0.0.0/0"
  from_port = 443
  ip_protocol = "tcp"
  to_port = 443
}
# outbound rule
resource "aws_vpc_security_group_egress_rule" "myegressrule" {
  security_group_id = aws_security_group.mysecuritygroup.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "-1"
}
# instance
resource "aws_instance" "myec2instance" {
  for_each = tomap({
    Master1 = "ami-05cf1e9f73fbad2e2"
    Worker1 = "ami-05cf1e9f73fbad2e2"
    Worker2 = "ami-0fdfb4d987b63ae72"
    Worker3 = "ami-0cca150d127c2216f"
  })
  key_name = aws_key_pair.mykeypair.key_name
  vpc_security_group_ids = [aws_security_group.mysecuritygroup.id]
  ami = each.value
  instance_type = var.ec2_instance_type
  root_block_device {
    volume_size = var.ec2_instance_volume_size
    volume_type = var.ec2_instance_volume_type
  }
  tags = {
    Name = each.key
  }
}