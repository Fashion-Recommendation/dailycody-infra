# EC2 keypair
resource "aws_key_pair" "keypair" {
    key_name = var.keypair_name
    public_key = file("./${var.keypair_name}.pub")
}