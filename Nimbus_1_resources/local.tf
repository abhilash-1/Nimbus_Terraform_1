locals{
    ami_id = data.aws_ami.redhat
}

locals {
    common_tags = {
        Project = "Roboshop"
        env = "dev"
        User = "Admin"
    }
}