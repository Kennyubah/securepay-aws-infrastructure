#!/bin/bash
set -euxo pipefail

dnf update -y

dnf install -y httpd git amazon-cloudwatch-agent

systemctl enable httpd
systemctl start httpd

mkdir -p /opt/securepay

cat <<'EOF' > /opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json
{
  "logs": {
    "logs_collected": {
      "files": {
        "collect_list": [
          {
            "file_path": "/var/log/httpd/access_log",
            "log_group_name": "/securepay/application",
            "log_stream_name": "{instance_id}/access"
          },
          {
            "file_path": "/var/log/httpd/error_log",
            "log_group_name": "/securepay/application",
            "log_stream_name": "{instance_id}/error"
          }
        ]
      }
    }
  }
}
EOF

systemctl enable amazon-cloudwatch-agent
systemctl restart amazon-cloudwatch-agent

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
<title>SecurePay</title>
</head>
<body>
<h1>SecurePay Proof of Concept</h1>
<p>Application server deployed successfully using Terraform.</p>
</body>
</html>
EOF
