resource "aws_security_group" "db_sg" {
    name = "${var.project_name}-db-sg"
    vpc_id = var.vpc_id

    ingress {
        from_port = var.db_port
        to_port = var.db_port
        protocol = "tcp"
        security_groups = [ aws_security_group.private_sg.id ]
    }

    ingress {
        from_port = var.db_port
        to_port = var.db_port
        protocol = "tcp"
        security_groups = [ aws_security_group.public_sg.id ]
    }
}