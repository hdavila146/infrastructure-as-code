terraform {
  source = "git::ssh://git@ssh.dev.azure.com/v3/infra/infrastructure-as-code/infra-modules//networking/vnet?ref=1.0.0"
}

include {
  path = find_in_parent_folders()
}

include location {
  path = "../region.hcl"
}

include environment {
  path = "../../../env.hcl"
}

locals {
  # You can now access the location variable from the parent file
  location    = read_terragrunt_config(find_in_parent_folders("region.hcl")).locals.location
  environment = read_terragrunt_config(find_in_parent_folders("env.hcl")).locals.environment
}

inputs = {
  resource_group_name = "rg-aks-${local.environment}"
  location            = "East US 2"
  vnet_name           = "vnet-aks-${local.environment}"
  address_space       = ["10.30.0.0/16"]
  subscription_id     = "01234567-450d-b7f1-012345678910"
  enable_route_table = true
  route_table_name   = "rt-to-hub"
  enable_nat_gateway  = false
  nat_gateway_name    = "nat-gw-${local.environment}"
  nat_gateway_ip_name = "nat-gw-ip-${local.environment}"

  subnets = {
    SubnetNodes = {
      address_prefix         = "10.30.0.0/22"
      nsg_name               = "nsg-aks-nodes-${local.environment}"
      associate_route_table  = true
      associate_nat_gateway  = false
    }
    SubnetServices = {
      address_prefix = "10.30.16.0/22"
      nsg_name       = "nsg-core-${local.environment}"
      associate_route_table  = true
      associate_nat_gateway  = false
    }
  }

  # Custom routes to add to the route table
  routes = [
    {
      name           = "default-via-${local.environment}"
      address_prefix = "0.0.0.0/0"
      next_hop_type  = "Internet"
    }
  ]

  peerings = {
    hub = {
      remote_vnet_id          = "/subscriptions/01234567-450d-b7f1-012345678911/resourceGroups/rg-hub-network/providers/Microsoft.Network/virtualNetworks/vnet-hub"
      remote_vnet_name        = "vnet-hub"
      allow_forwarded_traffic = true
      allow_gateway_transit   = true
    }
  }

  tags = {
    environment = "aks-${local.environment}"
    project     = "aks-networking"
  }
}
