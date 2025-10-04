variable "vpc_azs" {
  default = ""
}
variable "vpc_private_subnets" {
  default = ""
}
variable "vpc_public_subnets" {
  default = ""
}
variable "vpc_name" {
  default = ""
}
variable "vpc_cidr" {
  default = ""
}

module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = var.vpc_name
  cidr = var.vpc_cidr

  azs             = var.vpc_azs
  private_subnets = var.vpc_private_subnets
  public_subnets  = var.vpc_public_subnets

  enable_nat_gateway = true
  single_nat_gateway  = true
enable_vpn_gateway = false

  tags = {
    Terraform   = "true"
    Environment = "dev"
    created_by  = "surendar_kani"
  }
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "vpc_cidr" {
  value = module.vpc.vpc_cidr_block
}

output "private_route_table_ids" {
  value = module.vpc.private_route_table_ids
}
