variable "environment" {
  default     = "dev"
}

variable "project" {
  default     = "roboshop"
}

variable "ami_id" {
  type        = string
  description = "The Amazon Machine Image (AMI) ID to use for the EC2 instance"
  default     = "ami-0055977a6e828a4f4" # Replace with your default AMI ID
}

variable "instance_type" {
  type        = string
  description = "instance type for the EC2 instance"
  default     = "t3.micro"

validation {
    condition = contains(
      ["t3.micro", "t3.small", "t3.medium", "t3.large"],
      var.instance_type
    )

    error_message = "The environment must be t3.micro or t3.small or t3.medium or t3.large."
    }
}
variable "instances" {
  type = map
  default = {
    mongodb = {
      instance_type = "t3.micro"
      port_no = 27017
    },
    redis = {
      instance_type = "t3.micro"
      port_no = 6379
    },
    rabbitmq = {
      instance_type = "t3.micro"
      port_no = 5672
    },
    mysql = {
      instance_type = "t3.micro"
      port_no = 3306
    }
    catalogue = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    user = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    cart = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    shipping = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    payment = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    frontend = {
      instance_type = "t3.micro"
      port_no = 80
    }
  }
}
variable "zone_id" {
  default = "Z062269339V3YGDRISM5J"
}

variable "domain_name" {
  default = "daws93s.store"
}