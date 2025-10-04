module "jump_box" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "devops_operation_host"

  instance_type               = "t3.small"
  monitoring                  = false
  subnet_id                   = module.hub_vpc1.private_subnets[0]
  create_iam_instance_profile = true
  iam_role_policies = {
    AdministratorAccess = "arn:aws:iam::aws:policy/AdministratorAccess",
    session_manager     = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }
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

  tags = {
    Terraform   = "true"
    Environment = "dev"
    Name        = "k8snode1"
    Role        = "jump_box"
    Filter = "k8s"
  }
}
output "security_group_id" {
  description = "ID of the security group"
  value       = module.jump_box.security_group_id
}
