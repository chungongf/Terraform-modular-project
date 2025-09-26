output "instance_ids" { value = aws_instance.this[*].id }
output "sg_id"        { value = aws_security_group.app.id }


#If you want the module to attach instances to the ALB Target Group automatically, 
#add a target_group_arn variable and an
#aws_lb_target_group_attachment looping over aws_instance.this. 
#Many teams attach from the root after both modules are created—either is fine.