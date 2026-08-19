# create vpc
1 public
1 private
10.0.0.0/16
1az
no endpoints

# marketplace
go to ami market place, search for jumpbox, select guacomole, reach instructions

launch the cloudformation stack
create changeset to see the items created.

## ec2 instance
once launched, subsribe for it, 
name jumpbox
add keypair, incase to enter the instance or use ssm
set same vpc
public subnet
launch
add public ip address
if you forgot, setup a elastic ip
update sg, add the sg for the second instance




# launch second instance
simple ec2 instance, use nacl template.yaml
same vpc, 
private subnet
ENSURE sam az, if 1 , it will be same
ensure the ec2

## thrid instance to test if fails
same vpc, 
public
same sg, hold both,
set role
add keypair, for ssh
get keypair and save it


## for rdp
ensure you get the password and key
under authentication add that password, und

## Test instance
go to the site of the instance, login with the default values
we should see no conections, log out and relogin

manually add the info of the instance onto the jumpbox guacamole page 
go to seetings
connection

add name
Root location
Ssh

set port 22
hostname ip addr (private ip)
paste private key
no passphrase so skip
try connect to instance
once inside run whoami