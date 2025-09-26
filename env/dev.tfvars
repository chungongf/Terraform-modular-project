project        = "myapp"
environment    = "dev"
aws_region     = "us-east-1"
aws_profile    = "default"

vpc_cidr             = "10.10.0.0/16"
azs                  = ["us-east-1a", "us-east-1b"]
public_subnet_cidrs  = ["10.10.1.0/24", "10.10.2.0/24"]
private_subnet_cidrs = ["10.10.11.0/24", "10.10.12.0/24"]
enable_nat           = true

instance_count  = 1
instance_type   = "t3.micro"
ami_id          = "ami-0c101f26f147fa7fd" # replace with your region’s latest Amazon Linux 2023
key_name        = null
ec2_user_data   = <<-EOT
#!/bin/bash
echo "Hello from DEV" > /var/www/html/index.html
python3 -m http.server 80 --directory /var/www/html &
EOT

bucket_name          = "myapp-dev-artifacts-123456"
bucket_force_destroy = true

alb_enable_https    = false
alb_certificate_arn = null
alb_target_port     = 80
