resource "aws_instance" "workspaces-demo" {
  ami           = data.aws_ami.join-devops.id
  instance_type = lookup(var.instance_type, terraform.workspace)
  vpc_security_group_ids = [aws_security_group.workspaces-demo.id]
  
  tags = var.ec2_tags
  
}
resource "aws_security_group" "workspaces-demo" {
  name        = "roboshop-workspaces-demo"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port        = var.from_port
    to_port          = var.from_port
    protocol         = "-1"
    cidr_blocks      = var.cidr
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  tags = {
    name = "roboshop-workspaces-demo"
  }
  lifecycle {
    create_before_destroy = true
  }
}
