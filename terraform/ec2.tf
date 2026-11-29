data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
resource "aws_key_pair" "terraform_key" {
  key_name   = var.key_pair_name
  public_key = file("${path.module}/${var.key_pair_name}.pub")
}


resource "aws_instance" "terraform-server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.terraform_key.key_name
  subnet_id              = aws_subnet.public_subnet[1].id
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  # storate block for the root volume
  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name = "${var.name}-terraform-server"
  }

}