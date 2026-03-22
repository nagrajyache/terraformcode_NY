module "ec2" {
  source = "./modules/ec2"

  for_each = {
    qa   = "qaserver"
    dev  = "devserver"
    prod = "prodserver"
  }

  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  instance_name = each.value

  tags = merge(
    local.common_tags,
    {
      Environment = each.key
    }
  )
}
