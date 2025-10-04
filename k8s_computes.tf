module "nodes" {
  source                 = "./modules/nodes"
  k8snode1_instance_type = "t3.small"
  k8scpl_instance_type   = "t3.small"
  k8snode2_instance_type = "t3.small"

  k8scpl_subnet_id   = module.k8s_spoke_vpc1.private_subnets[0]
  k8snode1_subnet_id = module.k8s_spoke_vpc2.private_subnets[0]
  k8snode2_subnet_id = module.k8s_spoke_vpc3.private_subnets[0]
  k8scpl_iam_role_policies = {
    AdministratorAccess = "arn:aws:iam::aws:policy/AdministratorAccess",
    session_manager     = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }

  k8snode1_iam_role_policies = {
    AdministratorAccess = "arn:aws:iam::aws:policy/AdministratorAccess",
    session_manager     = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }
  k8snode2_iam_role_policies = {
    AdministratorAccess = "arn:aws:iam::aws:policy/AdministratorAccess",
    session_manager     = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }

  k8snode1_security_group_ingress_rules = {
    ssh = {
      referenced_security_group_id   = module.jump_box.security_group_id
      from_port   = 22
      to_port     = 22
      description = "SSH from my IP"
    }
  }
k8snode2_security_group_ingress_rules ={
  ssh = {
    referenced_security_group_id   = module.jump_box.security_group_id
    from_port   = 22
    to_port     = 22
    description = "SSH from my IP"
  }
}
k8scpl_security_group_ingress_rules ={
  ssh = {
    referenced_security_group_id   = module.jump_box.security_group_id
    from_port   = 22
    to_port     = 22
    description = "SSH from my IP"
  }
}

  k8s_compute_tags = {
    Filter = "k8s"
  }

}


