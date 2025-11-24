## Vpc
resource "aws_vpc" "vpc" {
    cidr_block = var.vpc_cidr
    enable_dns_hostnames = true
    tags = { Name = "${var.project_name}-vpc" }
}

locals {
  vpc_id = aws_vpc.vpc.id
}

## Subnet
resource "aws_subnet" "private_subnet" {
    for_each = var.private_subnets

    vpc_id = local.vpc_id
    cidr_block = each.value.cidr_block
    availability_zone = each.value.availability_zone
    map_public_ip_on_launch = false
    tags = { Name = "${var.project_name}-${each.key}"}
}

resource "aws_subnet" "public_subnet" {
    for_each = var.public_subnets

    vpc_id = local.vpc_id
    cidr_block = each.value.cidr_block
    availability_zone = each.value.availability_zone
    map_public_ip_on_launch = true
    tags = { Name = "${var.project_name}-${each.key}"}
}

## InternetGateway
resource "aws_internet_gateway" "igw" {
    vpc_id = local.vpc_id
    tags = { Name = "${var.project_name}-igw"}
}

## RoutingTable
resource "aws_route_table" "public_rt" {
    vpc_id = local.vpc_id
    route {
        cidr_block = var.route_table_cidr
        gateway_id = aws_internet_gateway.igw.id
    }
    tags = { Name = "${var.project_name}-public-rt" }
} 

resource "aws_route_table" "private_rt" {
    vpc_id = local.vpc_id
    tags = { Name = "${var.project_name}-private-rt"}
}

resource "aws_route_table_association" "routing_public_ac" {
    for_each = aws_subnet.public_subnet

    subnet_id = each.value.id
    route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "routing_private_ac" {
    for_each = aws_subnet.private_subnet

    subnet_id = each.value.id
    route_table_id = aws_route_table.private_rt.id
}