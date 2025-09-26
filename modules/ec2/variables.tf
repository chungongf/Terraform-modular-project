variable "project"            { type = string }
variable "environment"        { type = string }

variable "vpc_id"             { type = string }
variable "private_subnet_ids" { type = list(string) }

variable "instance_count"     { type = number }
variable "instance_type"      { type = string }
variable "ami_id"             { type = string }
variable "key_name" {
  type    = string
  default = null
}
variable "user_data" {
    type  = string
    default = "null"
}         

variable "alb_sg_id"          { type = string }
variable "app_port"           { type = number }
