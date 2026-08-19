## search for vpc lattice

## create service network
set name
add vpc assosiations, default
set network access to none (easy access)
no resource sharing

## create a service
set name
set auth, none
nor esource sharing

define listener, http port 80, create target group    , assosiate target group,
choose lattice network
create vpc latice service

## target group
web servers name
http port 80
http1 protocol
spin up 1-2 instances for testing, use acel template, ensure same vpc, ensure public ip
register instances
create target group

ensure its healthy after service has been linked

## test
under vpc lattice service, go to service assositations, get domain name

spin up another ec2 instance, same vpc same , same subnet , same sg,
go to lattice service, another webserver2

add listener, create another target group, to hold the just created instance (ttp , port 80). and create.

login to the first instance and use wget or curl the domain name of the second one