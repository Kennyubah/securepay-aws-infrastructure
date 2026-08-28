resource "aws_iam_role" "securepay_ec2_role" {

  name = "SecurePay-EC2-Role"

  assume_role_policy = jsonencode({

    Version = "2012-10-17"

    Statement = [
      {

        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"

      }
    ]
  })

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-EC2-Role"
    }
  )
}
resource "aws_iam_role_policy_attachment" "ssm" {

  role = aws_iam_role.securepay_ec2_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
resource "aws_iam_role_policy_attachment" "cloudwatch" {

  role = aws_iam_role.securepay_ec2_role.name

  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}
resource "aws_iam_instance_profile" "securepay_instance_profile" {

  name = "SecurePay-InstanceProfile"

  role = aws_iam_role.securepay_ec2_role.name

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-InstanceProfile"
    }
  )
}