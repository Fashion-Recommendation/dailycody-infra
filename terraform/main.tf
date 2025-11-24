locals {
    default_keypair_id = aws_key_pair.keypair.id
    project_name = "daily-cody"
    azs = ["ap-northeast-2a", "ap-northeast-2c"]
}

## Vpc
module "daily_cody_vpc" {
    source = "./modules/vpc"
    project_name = local.project_name
    vpc_cidr = "10.0.0.0/16"
    private_subnets = {
        private-1: {
            cidr_block = "10.0.11.0/24"
            availability_zone = local.azs[0]
        },
        private-2: {
            cidr_block = "10.0.22.0/24"
            availability_zone = local.azs[1]
        }
    }
    public_subnets = {
        public-1: {
            cidr_block = "10.0.10.0/24"
            availability_zone = local.azs[0]
        },
        public-2: {
            cidr_block = "10.0.20.0/24"
            availability_zone = local.azs[1]
        }
    }
    route_table_cidr = "0.0.0.0/0"
}

## SecurityGroups
module "daily_cody_sg" {
    source = "./modules/security_groups"
    project_name = local.project_name
    vpc_id = module.daily_cody_vpc.vpc_id
    db_port = 5432
}

## ec2
module "daily_cody_instance" {
    source = "./modules/ec2-instance"
    project_name = local.project_name
    key_pair_id = local.default_keypair_id
    subnet_ids = {
        public: module.daily_cody_vpc.public_subnet_ids["public-1"]
        private: module.daily_cody_vpc.private_subnet_ids["private-1"]
    }
    security_groups = {
        public: module.daily_cody_sg.public_sg_id
        private: module.daily_cody_sg.private_sg_id
    }
}

## database
module "daily_cody_db" {
    source = "./modules/rds"
    project_name = local.project_name
    db_info = {
        name: var.db_name
        username: var.db_username
        password: var.db_password
    }
    subnets = [
        for key, value in module.daily_cody_vpc.private_subnet_ids:
            value
    ]
    security_groups = [module.daily_cody_sg.db_sg_id]
    availability_zone = local.azs[0]
}