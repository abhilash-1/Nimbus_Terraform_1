variable instance_type {
    type = string
    default = "t3.micro"
}

variable instances {
    type = list 
    default = ["catalogue"]
}

variable env {
    type = string
    default = "dev"
  
}