resource "aws_instance" "bastion" {
  ami = data.aws_ami.amazon_linux.id  
  instance_type = var.instance_type

  subnet_id              = module.network.public_subnet_ids[0]
  vpc_security_group_ids = [aws_security_group.bastion_sg.id]

  associate_public_ip_address = true

  tags = {
    Name = "bastion-ec2"
  }

  provisioner "local-exec" {
  command = "echo Bastion Public IP: ${self.public_ip}"
}
}