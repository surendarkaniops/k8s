variable "peer_owner_id" {
  default = "160071257600"
}

module "hub_vpc1" {
  source              = "./modules/network"
  vpc_name            = "k8s_hub_vpc1"
  vpc_cidr            = "10.0.0.0/22"
  vpc_azs             = ["us-east-1a", "us-east-1b"]
  vpc_private_subnets = ["10.0.0.0/24", "10.0.1.0/24"]
  vpc_public_subnets  = ["10.0.2.0/24"]
}

module "hub_vpc2" {
  source              = "./modules/network"
  vpc_name            = "k8s_hub_vpc2"
  vpc_cidr            = "10.0.4.0/22"
  vpc_azs             = ["us-east-1a", "us-east-1b"]
  vpc_private_subnets = ["10.0.4.0/24", "10.0.5.0/24"]
  vpc_public_subnets  = ["10.0.6.0/24"]
}

module "k8s_spoke_vpc1" {
  source              = "./modules/network"
  vpc_name            = "k8s_vpc1"
  vpc_cidr            = "10.0.8.0/22"
  vpc_azs             = ["us-east-1a", "us-east-1b"]
  vpc_private_subnets = ["10.0.8.0/24", "10.0.9.0/24"]
  vpc_public_subnets  = ["10.0.10.0/24"]
}

module "k8s_spoke_vpc2" {
  source              = "./modules/network"
  vpc_name            = "k8s_vpc2"
  vpc_cidr            = "10.0.12.0/22"
  vpc_azs             = ["us-east-1a", "us-east-1b"]
  vpc_private_subnets = ["10.0.12.0/24", "10.0.13.0/24"]
  vpc_public_subnets  = ["10.0.14.0/24"]
}

module "k8s_spoke_vpc3" {
  source              = "./modules/network"
  vpc_name            = "k8s_vpc3"
  vpc_cidr            = "10.0.16.0/22"
  vpc_azs             = ["us-east-1a", "us-east-1b"]
  vpc_private_subnets = ["10.0.16.0/24", "10.0.18.0/24"]
  vpc_public_subnets  = ["10.0.17.0/24"]
}


resource "aws_vpc_peering_connection" "between_hubs" {
  peer_owner_id = var.peer_owner_id
  peer_vpc_id   = module.hub_vpc1.vpc_id
  vpc_id        = module.hub_vpc2.vpc_id
  auto_accept = true

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }
}

# From hub 1 to hub 2
resource "aws_route" "hub_1_to_hub_2" {
  count = length(module.hub_vpc1.private_route_table_ids)

  route_table_id            = module.hub_vpc1.private_route_table_ids[count.index]
  destination_cidr_block    = module.hub_vpc2.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.between_hubs.id
}

# From hub 2 to hub 1
resource "aws_route" "hub_2_to_hub_1" {
  count = length(module.hub_vpc2.private_route_table_ids)

  route_table_id            = module.hub_vpc2.private_route_table_ids[count.index]
  destination_cidr_block    = module.hub_vpc1.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.between_hubs.id
}


resource "aws_vpc_peering_connection" "hub_vpc1_to_k8s_spoke_vpc1" {
  peer_owner_id = var.peer_owner_id
  peer_vpc_id   = module.hub_vpc1.vpc_id
  vpc_id        = module.k8s_spoke_vpc1.vpc_id
  auto_accept =  true

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }
}

# hub_vpc1_to_k8s_spoke_vpc1
resource "aws_route" "hub_vpc1_to_k8s_spoke_vpc1" {
  count = length(module.hub_vpc1.private_route_table_ids)

  route_table_id            = module.hub_vpc1.private_route_table_ids[count.index]
  destination_cidr_block    = module.k8s_spoke_vpc1.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.hub_vpc1_to_k8s_spoke_vpc1.id
}

# k8s_spoke_vpc1_to_hub_vpc1
resource "aws_route" "k8s_spoke_vpc1_to_hub_vpc1" {
  count = length(module.k8s_spoke_vpc1.private_route_table_ids)

  route_table_id            = module.k8s_spoke_vpc1.private_route_table_ids[count.index]
  destination_cidr_block    = module.hub_vpc1.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.hub_vpc1_to_k8s_spoke_vpc1.id
}


resource "aws_vpc_peering_connection" "hub_vpc1_to_k8s_spoke_vpc2" {
  peer_owner_id = var.peer_owner_id
  peer_vpc_id   = module.hub_vpc1.vpc_id
  vpc_id        = module.k8s_spoke_vpc2.vpc_id
  auto_accept =  true

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }
}

# hub_vpc1_to_k8s_spoke_vpc2
resource "aws_route" "hub_vpc1_to_k8s_spoke_vpc2" {
  count = length(module.hub_vpc1.private_route_table_ids)

  route_table_id            = module.hub_vpc1.private_route_table_ids[count.index]
  destination_cidr_block    = module.k8s_spoke_vpc2.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.hub_vpc1_to_k8s_spoke_vpc2.id
}

# k8s_spoke_vpc2_to_hub_vpc1
resource "aws_route" "k8s_spoke_vpc2_to_hub_vpc1" {
  count = length(module.k8s_spoke_vpc2.private_route_table_ids)

  route_table_id            = module.k8s_spoke_vpc2.private_route_table_ids[count.index]
  destination_cidr_block    = module.hub_vpc1.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.hub_vpc1_to_k8s_spoke_vpc2.id
}

resource "aws_vpc_peering_connection" "hub_vpc1_to_k8s_spoke_vpc3" {
  peer_owner_id = var.peer_owner_id
  peer_vpc_id   = module.hub_vpc1.vpc_id
  vpc_id        = module.k8s_spoke_vpc3.vpc_id
  auto_accept =  true

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }
}


# hub_vpc1_to_k8s_spoke_vpc3
resource "aws_route" "hub_vpc1_to_k8s_spoke_vpc3" {
  count = length(module.hub_vpc1.private_route_table_ids)

  route_table_id            = module.hub_vpc1.private_route_table_ids[count.index]
  destination_cidr_block    = module.k8s_spoke_vpc3.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.hub_vpc1_to_k8s_spoke_vpc3.id
}

# k8s_spoke_vpc3_to_hub_vpc1
resource "aws_route" "k8s_spoke_vpc3_to_hub_vpc1" {
  count = length(module.k8s_spoke_vpc3.private_route_table_ids)

  route_table_id            = module.k8s_spoke_vpc3.private_route_table_ids[count.index]
  destination_cidr_block    = module.hub_vpc1.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.hub_vpc1_to_k8s_spoke_vpc3.id
}


output "hub_vpc1_private_route_table_id" {
  value = module.hub_vpc1.private_route_table_ids
}

output "hub_vpc2_private_route_table_id" {
  value = module.hub_vpc2.private_route_table_ids
}

output "k8s_spoke_vpc1_private_route_table_id" {
  value = module.k8s_spoke_vpc1.private_route_table_ids
}

output "k8s_spoke_vpc2_private_route_table_id" {
  value = module.k8s_spoke_vpc2.private_route_table_ids
}

output "k8s_spoke_vpc3_private_route_table_id" {
  value = module.k8s_spoke_vpc3.private_route_table_ids
}