Remember its very hard to setup ipv6 only, we need some parts ipv4 
## Create a vpc with ipv6 cidr block

## create a subnet and provide the vpc id, the ipv6 cidr block

## enable dns 64

## now create the egress internet gateway
 
## now create the regular internet gateway

## attach both gateways
    
## create nat gateway, requires ec2 allocation id

## create the routing table

## create route to egress gateway internet (internet) + regular internet gateway (internet), then add nat gateway  (translation ip - 62:ff9b::/96) 

## launch ec2 instances into subnet with ipv6   
## setup sessions manager, create role with a ssmmanagedinstance core

## log in as ec2-user

## run curl ifconfig.me to get ip address of runnin g application, should be ipv6
