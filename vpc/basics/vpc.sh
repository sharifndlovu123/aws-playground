#!/usr/bin/env bash

# create vpc

VPC_ID=$(aws ec2 create-vpc \
--region us-east-1 \
--cidr-block 10.0.0.0/16 \
--tag-specifications ResourceType=vpc,Tags=[{Key=Name,Value=MyVpcTesting}] \
--query Vpc.VpcId \
--output text)

echo "VPC ID: $VPC_ID"


# modify vpc to allow dns hosting names
aws ec2 modify-vpc-attribute \
--vpcidid $VPC_ID \
--enable-dns-hostnames "{\"Value\":true}"


# create igw

IGW_ID=$(aws ec2 create-internet-gateway \
--region us-east-1 \
--tag-specifications ResourceType=internet-gateway,Tags=[{Key=Name,Value=my-igwTesting}] \
--query InternetGateway.InternetGatewayId \
--output text)

echo "IGW ID: $IGW_ID"

# attach igw
aws ec2 attach-internet-gateway \
--internet-gateway-id $IGW_ID \
--vpc-id $VPC_ID


# create new subnet
SUBNET_ID=$(aws ec2 create-subnet \
--vpc-id $VPC_ID \
--cidr-block 10.0.0.0/24 \
--tag-specifications ResourceType=subnet,Tags=[{Key=Name,Value=my-ipv4-only-subnet-test}] \
--query Subnet.SubnetId)


# configure subnet to autoassign pulbic ipv4 addresses rather than private
aws ec2 modify-subnet-attribute --subnet-id $SUBNET_ID --map-public-ip-on-launch


# get vpc default route table
ROUTE_TBL_ID=$(aws ec2 describe-route-tables \
--filters "Name=vpc-id,Values$VPC_ID" "Name=assosiation.main,Values=true" \
--query "RouteTables[].RouteTableID[]" \
--output text)


# assosiate-route-table and subnets
aws ec2 assosiate-route-table \
--route-table-id $ROUTE_TBL_ID \
--subnet-id $SUBNET_ID\

# add route for RT to IGW
aws ec2 create-route \
--route-table-id $ROUTE_TBL_ID \
--destination-cidr-block 0.0.0.0/0 \
--gateway-id $IGW_ID