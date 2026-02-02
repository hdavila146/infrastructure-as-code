locals {
  env_variables = read_terragrunt_config(find_in_parent_folders("env.hcl"))
  environment   = local.env_variables.locals.environment
  region        = local.env_variables.locals.aws_region

}

terraform {
  source = "tfr:///terraform-aws-modules/vpc/aws?version=5.0.0"
}

include {
  path = find_in_parent_folders()
}

inputs = {
  name = local.env_variables.locals.vpc_name
  region = local.env_variables.locals.aws_region

  cidr = "10.10.0.0/16"
  
  azs             = [
    "${local.env_variables.locals.aws_region}a", 
    "${local.env_variables.locals.aws_region}b"
    ]
  public_subnets  = [
    "10.10.0.0/22", 
    "10.10.4.0/22" 
    ],
  private_subnets = [
    "10.10.8.0/22",
    "10.10.12.0/22"
    ],
  intra_subnets   = [
    "10.10.16.0/22",
    "10.10.20.0/22"
    ]
  database_subnets = [
    "10.10.24.0/24",
    "10.10.25.0/24"
    ]

  create_database_subnet_group  = true
  enable_nat_gateway     = true
  single_nat_gateway     = true
  one_nat_gateway_per_az = false
  enable_dns_support     = true
  enable_dns_hostnames   = true

  public_subnet_tags = {
    "kubernetes.io/role/elb" = 1
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = 1
  }
  
  extra_tags = {
    "kubernetes.io/cluster/${local.env_variables.locals.cluster_name}" = "shared"
  }
  public_subnet_extra_tags = {
    "kubernetes.io/role/elb" = 1
  }
  private_subnet_extra_tags = {
    "kubernetes.io/role/internal-elb" = 1
  }
  
  tags = {
    Terraform = "true"
    Environment = local.env_variables.locals.environment
 }
}
