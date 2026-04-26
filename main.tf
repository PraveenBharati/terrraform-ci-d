module "vpc" {
  source = "/modules/vpc"

  vpc_cidr              = var.vpc_cidr
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
}

module "security" {
  source = "/modules/security"

  vpc_id = module.vpc.vpc_id
}

module "alb" {
  source = "/modules/alb"

  vpc_id         = module.vpc.vpc_id
  subnets        = module.vpc.public_subnets
  alb_sg         = module.security.alb_sg
}

module "ec2" {
  source = "/modules/ec2"

  subnet_id  = module.vpc.private_subnets[0]
  ec2_sg     = module.security.ec2_sg
  target_arn = module.alb.target_group_arn
}

