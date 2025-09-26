# --- VPC ---
module "vpc" {
  source = "./modules/vpc"

  project              = var.project
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_nat           = var.enable_nat
}

# --- S3 bucket (for app assets/logs/etc.) ---
module "s3" {
  source             = "./modules/s3"
  project            = var.project
  environment        = var.environment
  bucket_name        = var.bucket_name
  force_destroy      = var.bucket_force_destroy
}

# --- ALB (public) ---
module "alb" {
  source            = "./modules/alb"
  project           = var.project
  environment       = var.environment
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids

  target_port       = var.alb_target_port
  enable_https      = var.alb_enable_https
  certificate_arn   = var.alb_certificate_arn # required if enable_https=true
}

# --- EC2 (in private subnets, only ALB can reach it) ---
module "ec2" {
  source               = "./modules/ec2"
  project              = var.project
  environment          = var.environment

  vpc_id               = module.vpc.vpc_id
  private_subnet_ids   = module.vpc.private_subnet_ids
  instance_count       = var.instance_count
  instance_type        = var.instance_type
  ami_id               = var.ami_id
  key_name             = var.key_name
  user_data            = var.ec2_user_data

  # allow traffic from ALB SG to instances
  alb_sg_id            = module.alb.sg_id
  app_port             = var.alb_target_port
}
