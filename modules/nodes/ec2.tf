# Control host 1
variable "k8scpl_subnet_id" {
  default = ""
}
variable "k8scpl_instance_type" {
  default = ""
}
variable "k8scpl_iam_role_policies" {
  default = {}
}

variable "k8s_compute_tags" {
  default = ""
}
variable "k8scpl_security_group_ingress_rules" {
  default = ""
}
module "k8scpl" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "k8scpl"

  instance_type               = var.k8scpl_instance_type
  monitoring                  = false
  subnet_id                   = var.k8scpl_subnet_id
  create_iam_instance_profile = true
  iam_role_policies           = var.k8scpl_iam_role_policies
  metadata_options = {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 8
    instance_metadata_tags      = "enabled"
  }
  root_block_device = {
    encrypted  = false
    type       = "gp3"
    throughput = 200
    size       = 100
  }

  security_group_ingress_rules = var.k8scpl_security_group_ingress_rules

  tags = merge({
    Terraform   = "true"
    Environment = "dev"
    Name        = "k8scpl"
    Role        = "k8scpl"
  }, var.k8s_compute_tags)

}

# Node 1
variable "k8snode1_subnet_id" {
  default = ""
}
variable "k8snode1_instance_type" {
  default = ""
}
variable "k8snode1_iam_role_policies" {
  default = {}
}
variable "k8snode1_ingress_cidr_blocks" {
  default = ""
}
variable "k8snode1_security_group_ingress_rules" {
  default = ""
}

module "k8snode1" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "k8snode1"

  instance_type               = var.k8snode1_instance_type
  monitoring                  = false
  subnet_id                   = var.k8snode1_subnet_id
  create_iam_instance_profile = true
  iam_role_policies           = var.k8snode1_iam_role_policies

  metadata_options = {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 8
    instance_metadata_tags      = "enabled"
  }

  root_block_device = {
    encrypted  = false
    type       = "gp3"
    throughput = 200
    size       = 100
  }
  security_group_ingress_rules = var.k8snode1_security_group_ingress_rules

  tags = merge({
    Terraform   = "true"
    Environment = "dev"
    Name        = "k8snode1"
    Role        = "k8snodes"
  }, var.k8s_compute_tags)
}
#node 2
variable "k8snode2_subnet_id" {
  default = ""
}
variable "k8snode2_instance_type" {
  default = ""
}
variable "k8snode2_iam_role_policies" {
  default = {}
}
variable "k8snode2_ingress_cidr_blocks" {
  default = ""
}
variable "k8snode2_security_group_ingress_rules" {
  default = ""
}

module "k8snode2" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "k8snode2"

  instance_type               = var.k8snode2_instance_type
  monitoring                  = false
  subnet_id                   = var.k8snode2_subnet_id
  create_iam_instance_profile = true
  iam_role_policies           = var.k8snode2_iam_role_policies
  metadata_options = {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 8
    instance_metadata_tags      = "enabled"
  }
  root_block_device = {
    encrypted  = false
    type       = "gp3"
    throughput = 200
    size       = 100
  }
  security_group_ingress_rules = var.k8snode2_security_group_ingress_rules

  tags = merge({
    Terraform   = "true"
    Environment = "dev"
    Name        = "k8snode2"
    Role        = "k8snodes"
  },var.k8s_compute_tags)
}