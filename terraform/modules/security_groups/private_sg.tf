# 보안그룹 생성
resource "aws_security_group" "private_sg" {
    name = "${var.project_name}-private-sg"
    vpc_id = var.vpc_id

    egress {
        from_port = 0
         to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        security_groups = [ aws_security_group.public_sg.id ]
    }
}