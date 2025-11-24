variable "ami" {
  type = string
  default = "ami-0a71e3eb8b23101ed"
}

variable "instance_type" {
  type = string
  default = "t2.micro"
}

variable "project_name" {
  type = string
}

variable "key_pair_id" {
  type = string
}

variable "subnet_ids" {
  type = map(string)
}

variable "security_groups" {
  type = map(string)
}