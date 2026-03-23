variable "ami" {}
variable "instance_type" {}
variable "key_name" {}
variable "instance_name" {}
variable "vpc_id" {}
variable "subnet_id" {}
variable "tags" {
type = map(string)
}
variable "custom_ports" {
  description = "List of TCP ports to open"
  type        = list(number)
  default     = [22, 80, 443, 8080]  # Example: SSH, HTTP, HTTPS, custom app
}
