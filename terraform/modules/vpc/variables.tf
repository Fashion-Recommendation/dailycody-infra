variable "project_name" {
    type = string
}

variable "vpc_cidr" {
    type = string
}

variable "private_subnets" {
    type = map(map(string))
}

variable "public_subnets" {
    type = map(map(string))
}

variable "route_table_cidr" {
    type = string
}