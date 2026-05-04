resource "aws_instance" "app" {
  ami = data.aws_ami.amazon_linux.id  
  instance_type = var.instance_type

  subnet_id              = module.network.private_subnet_ids[0]
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  associate_public_ip_address = false

  tags = {
    Name = "app-ec2"
  }
}