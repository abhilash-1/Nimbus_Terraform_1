resource "aws_instance" "Nimbus_ec2"{
    count = length(var.instances)
    ami = local.ami_id
    instance_type =var.instance_type
    subnet_id = aws_subnet.Public_Nimbus_subnet.id
    tags = merge ( local.common_tags,{
            name = "${var.instances}-Nimbus-${var.env}"
        }
        )

}

