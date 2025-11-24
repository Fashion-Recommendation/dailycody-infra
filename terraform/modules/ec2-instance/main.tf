resource "aws_instance" "public_instance" {
    ami = var.ami
    instance_type = var.instance_type
    key_name = var.key_pair_id
    subnet_id = var.subnet_ids.public
    vpc_security_group_ids = [ var.security_groups.public ]
    associate_public_ip_address = true
    tags = { Name = "${var.project_name}-public" } 
}

resource "aws_instance" "private_instance" {
    ami = var.ami
    instance_type = var.instance_type
    key_name = var.key_pair_id
    subnet_id = var.subnet_ids.private
    vpc_security_group_ids = [ var.security_groups.private ]
    associate_public_ip_address = false
    tags = { Name = "${var.project_name}-private" } 
}