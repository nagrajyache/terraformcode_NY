module "vpc" {
  source = "./modules/vpc"

  tags = merge(
    local.common_tags,
    {
      Project = "CustomVPC"
    }
  )
}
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
  vpc_id        = module.vpc.vpc_id

  # Map environments to subnets
subnet_id = lookup(
  {
    prod = element(module.vpc.public_subnet_ids, 0)
    dev  = element(module.vpc.private_subnet_ids, 0)
    qa   = element(module.vpc.private_subnet_ids, 1)
  },
  each.key
)
  tags = merge(
    local.common_tags,
    {
      Environment = each.key
    }
  )
}
