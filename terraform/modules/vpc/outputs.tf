output "vpc_id" {
    value = aws_vpc.vpc.id
}

output "public_subnet_ids" {
    value = {
        for key, value in aws_subnet.public_subnet:
            key => value.id
    }
}

output "private_subnet_ids" {
    value = {
        for key, value in aws_subnet.private_subnet:
            key => value.id
    }
}