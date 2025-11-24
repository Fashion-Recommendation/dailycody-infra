variable "project_name" {
    type = string
}

variable "subnets" {
    type = list(string)
}

variable "db_info" {
    type = map(string)
}

variable "db_engine" {
    type = string
    default = "postgres"
}

variable "engine_version" {
    type = string
    default = "17.6"
}

variable "instance_class" {
    type = string
    default = "db.t3.micro"
}

variable "security_groups" {
    type = list(string)
}

variable "availability_zone" {
    type = string
}

