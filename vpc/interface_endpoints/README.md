
# interface_endpoints

APPROACH - ec2 in a private subnet, and use sessions manager to connect to it.
for sessions manager to work, the ec2instance needs to be able to reach the sessions manager IPV4 endpoint, a nat gateway coculd be used or a interface endpoint to securely talk to sessions manager


## create private subnet 

Create a simple vpc,
10.0.0.0/16
ipv4
1 az
0 public sub
1 private sub
no vpc endpoint

## launch our ec2 instance

copy the template to cloudformation or just deploy.

## go to sessions manager, it should state we cannot connect
go to vpc, find endpoints
create endpoint, we want sessions manager(not ec2 instance connect). select AWS Services, look for sessisons manager or systems manager (ssm)
Select vpc, the private endpoint

BEFORE we proceed, notice how we have 1 ENI for the ec2 instance.
ensure a subnet is attached , it should be the same subnet that the ec2 is on
click create now, 
go back to the ENI and we should see a second network interface

go back to instance and try connect.


## troubleshoot options
**we might have to reboot the ec2 instance

- under the new vpc add inbound sg, to allow the default sg for all traffic
- if it keeps failing, attach both sgs to the ec2 and vpc ,and try select all the ssm values under endpoints,select ssm all, and ec2-messages
- try setting everything to follow under one sg, default sg (best solutions)

sudo su - ec2-user