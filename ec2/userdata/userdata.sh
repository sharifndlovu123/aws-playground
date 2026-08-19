#!/usr/bin/env bash

#update system pack rep

sudo yum update -y

# Install apache httpd
sudo yum install -y httpd

#e Enable apache to start at boot
sudo systemctl enable httpd

# create custom html filre
cal <<EOF > /var/html/index.html
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title></title>
</head>
<body>
    <h1>Apache test</h1>
    <p>Hello World this is a test</p>
</body>
</html>
EOF

# restart apachh to apply changes
sudo systemctl restart httpd