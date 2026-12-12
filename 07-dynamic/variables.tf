variable "ingress_rules" {
  default = {
    ssh ={
        port_no = 22,
        cidr_blocks = ["0.0.0.0/0"]
        description = "opening port 22 from all IP for ssh access"

    },
    sql ={
        port_no = 3306,
        cidr_blocks = ["0.0.0.0/0"]
        description = "opening port 3306 from all IP for ssh access"

    },
    http ={
        port_no = 80,
        cidr_blocks = ["0.0.0.0/0"]
        description = "opening port 80 from all IP for ssh access"

    },
    tcp ={
        port_no = 8081,
        cidr_blocks = ["0.0.0.0/0"]
        description = "opening port 8081 from all IP for ssh access"

    },
  }
}