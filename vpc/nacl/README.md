Get VPC_ID

<!-- aws ec2 describe-vpcs 
--filters "Name-tag:Name,Values=project-vpc"
--query Vpcs.Vc
--output text -->

# Create NACL
```
aws ec2 create-network-acl --vpc-id vpc-0a5378bf6cbd0ac73
```


## Get Amazon Linux 2 AMI ID
```
aws ec2 describe-images \
--owners amazon \
--filters "Name=name,Values=amzn2-ami-hvm-*-x86_64-gp2" "Name=architecture,Values=x86_64" \ 
--query "Images | sort_by(@, &CreationDate)[-1].ImageId" \
--output text
```


# Once we've got our cloudformation sorted, connect to the ec2 instance

and run to change to ec2 user
check with whoami
```
sudo su - ec2-user 
```

## check for website , try curl
then try 
```
wget
```

## create index.html
```
wget localhost:90
```

# view apache 
```
ps aux | grep apache
```

the httpd, tells us its running


# view status
```
sudo systemctl status httpd
```


# go to the website
put the ipaddress onto google



#
```
aws ec2 create-network-acl-entry \
--network-acl-id acl-00e1760b9d3c9f4d3 \
--ingress \
--rule-number 90 \
--protocol -1 \
--port-range From=0,To=65535 \
--cidr-block 0.0.0.0/0 \
--rule-action deny
```

<!-- try access with and without nacl block -->