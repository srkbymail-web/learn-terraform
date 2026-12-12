/*variable "ami_id" {
  type        = string
  description = "The Amazon Machine Image (AMI) ID to use for the EC2 instance"
  default     = "ami-0055977a6e828a4f4" # Replace with your default AMI ID
}*/

/*variable "instance_type" {
  type        = map
  default = {
    dev = "t3.micro",
    sit = "t3.small",
    prod = "t3.medium"

  }
}*/ #modified to below

variable "instance_type" {
  type = string
  
}

variable "environment" {
  type = string
 
}

variable "ec2_tags" {
    type = map
    default = {
        Name = "roboshop-workspaces-demo"
        Environment = "dev"
        Terraform = "true"
        project = "roboshop"
        Component = "mongodb "
    }
}
variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}


variable "from_port" {
    type = number
    default = 0
}     
