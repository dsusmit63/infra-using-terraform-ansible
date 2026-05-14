variable "ec2_instance_type" {
  type = string
  description = "Type of EC2 instance"
}
variable "ec2_instance_volume_size" {
  type = number
  description = "Volume size of EC2 instance"
}
variable "ec2_instance_volume_type" {
  type = string
  description = "Volume type of EC2 instance"
}
variable "ec2_instance_tag" {
  type = string
  description = "Tag of EC2 instance"
}