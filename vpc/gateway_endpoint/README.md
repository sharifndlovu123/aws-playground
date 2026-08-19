deploy a lambda, and have it try to read whats in a s3 buckets, tell lambda to log out what it sees in the buckets
console will be easiest


# create a new vpc
10.0.0.0/16
1az
no public
1 private
no nat
vpc endpoint to s3 off, we will create it our selfs

## create gateway endpoint for vpc
select services
filter by gateway choose s3
choose new vpc route table, ensure private
full access policy
create

# create lambda
name it
ruby3.2
select arm64
enable vpc, this allows lambda to access vpc resources
select vpc and subnet
select sg, default

give ruby code to lambda

ensure lambda name and handler match

## create s3 bucket
set name, gatewayendpoint ie


## under confif go to permissions and add
find the existing role for the lambda
add inline policy (s3 full access) or listbucket, getobject and specifiy bucket name and arn , and finally any "/*"

## test
go to code, select test, 
no need to have payload since we not using it
