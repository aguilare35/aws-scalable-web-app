#!/bin/bash
dnf install -y httpd
systemctl enable --now httpd

cat > /var/www/html/index.html <<'EOF'
<html>
<head><title>AWS Assignment</title></head>
<body>
<h1>AWS EC2 Web Application</h1>
<p>Created by Eduardo Aguilar</p>
<p>Part A - EC2 Auto Scaling</p>
</body>
</html>
EOF
