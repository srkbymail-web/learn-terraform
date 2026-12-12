resource "aws_instance" "state-demo" {
  ami           = data.aws_ami.join-devops.id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.state-demo.id]
  
  tags = var.ec2_tags
  
}
resource "aws_security_group" "state-demo" {
  name        = "roboshop-state-demo"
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
    name = "roboshop-state-demo"
  }
}
