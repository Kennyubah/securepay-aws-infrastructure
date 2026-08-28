data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "securepay_app_server" {

  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  subnet_id = aws_subnet.public_subnet.id

  vpc_security_group_ids = [
    aws_security_group.securepay_app_sg.id
  ]

  key_name = aws_key_pair.securepay_key.key_name

  iam_instance_profile = aws_iam_instance_profile.securepay_instance_profile.name

  associate_public_ip_address = true

  user_data = file("${path.module}/user-data.sh")

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    # Amazon Linux 2023's current base snapshot requires at least 30 GiB.
    volume_size = 30
    volume_type = "gp3"
    encrypted   = true
  }

  # Ensures the agent has an encrypted destination before bootstrap runs.
  depends_on = [aws_cloudwatch_log_group.securepay_application]

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-AppServer"
    }
  )
}

resource "aws_key_pair" "securepay_key" {

  key_name   = "SecurePay-KeyPair"
  public_key = file(var.public_key_path)

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-KeyPair"
    }
  )
}
