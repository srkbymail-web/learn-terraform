resource "aws_instance" "locals-demo" {
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.locals-demo.id]
  
  tags = var.ec2_tags
  
}
resource "aws_security_group" "locals-demo" {
  name        = "roboshop-locals-demo"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port        = var.from_port
    to_port          = var.from_port
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  
}
