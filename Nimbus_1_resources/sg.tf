resource "aws_security_group" "Nimbus-app1_SG" {
    vpc_id = aws_instance.Nimbus_ec2.id
    name = "${var.instances}-sg"
  
}