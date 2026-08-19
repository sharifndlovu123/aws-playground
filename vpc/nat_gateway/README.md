# Natgaeway 

## create vpc
10.0.0.0/16
1az
no nat gateway
1 public
1 private
no endpoints



## create elastic ip
ipv4 pool


# create natgateway, 
choose single public subnet
set public type
get elastic IP
and ENSURE it deploys
requires the vpc to have an internet gateway attached to the route table
under private add a natgateway route under 0.0.0.0 


## get ec2 instance running with simple ssm role, remove apache webserver
get template.yaml 
private subnet for instance

## sg
ensure sg allows inbound and outbound everywhere

## deploy stack
refresh stack if errors persist