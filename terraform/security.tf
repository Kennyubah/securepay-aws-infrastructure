##############################################################
# Security Resources
#
# This file contains the security controls used by the
# SecurePay Proof of Concept, including Security Groups,
# IAM resources, encryption services, and audit logging.
##############################################################

resource "aws_security_group" "securepay_app_sg" {

  name        = "SecurePay-App-SG"
  description = "Security group for the SecurePay application server"
  vpc_id      = aws_vpc.securepay_vpc.id

  ingress {
    description = "SSH"

    from_port = 22
    to_port   = 22
    protocol  = "tcp"

    cidr_blocks = [
      var.admin_ip
    ]
  }

  ingress {
    description = "HTTP"

    from_port = 80
    to_port   = 80
    protocol  = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  egress {

    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-App-SG"
    }
  )
}
