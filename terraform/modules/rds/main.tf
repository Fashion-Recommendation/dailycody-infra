resource "aws_db_subnet_group" "db_subnet_group" {
    name = "${var.project_name}-db-sg"
    subnet_ids = var.subnets
}

resource "aws_db_instance" "database" {
    identifier = "${var.project_name}-database"
    allocated_storage = 30
    db_name = var.db_info.name
    engine = var.db_engine
    engine_version = var.engine_version
    instance_class = var.instance_class
    username = var.db_info.username
    password = var.db_info.password
    vpc_security_group_ids = var.security_groups
    db_subnet_group_name = aws_db_subnet_group.db_subnet_group.name
    availability_zone = var.availability_zone
    skip_final_snapshot = true
}