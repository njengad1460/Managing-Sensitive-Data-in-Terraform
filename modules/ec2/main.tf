data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  owners = ["099720109477"]
}

# EC2 
resource "aws_instance" "my_ec2" {

    ami = data.aws_ami.ubuntu.id
    instance_type = var.instance_type

    subnet_id = var.public_subnet_id

    vpc_security_group_ids = [ var.ec2_sg_id ]

    key_name = var.key_name

    associate_public_ip_address = true

    tags = {
      Name = "${var.project_name}-ec2"
    }

  
}