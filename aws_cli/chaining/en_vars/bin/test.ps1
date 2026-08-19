#!/bin/pwsh

# Variables
$region = "us-east-1" # Change to your desired region
$vpcId = "vpc-0123456789abcdef0" # Replace with your VPC ID
$instanceType = "t2.micro" # Instance type
$keyName = "my-key-pair" # Replace with your key pair name
$imageId = "ami-0c55b159cbfafe1f0" # Replace with your desired AMI ID (example for Amazon Linux 2)

# Query for the first subnet in the specified VPC
$subnetId = (aws ec2 describe-subnets --filters "Name=vpc-id,Values=$vpcId" --query "Subnets[0].SubnetId" --output text --region $region)

# Check if a subnet was found
if (-not $subnetId) {
    Write-Host "No subnet found in VPC $vpcId"
    exit 1
}

# Create an EC2 instance in the specified subnet
$instance = aws ec2 run-instances `
    --image-id $imageId `
    --count 1 `
    --instance-type $instanceType `
    --key-name $keyName `
    --subnet-id $subnetId `
    --region $region `
    --output json

# Output the instance details
$instance | ConvertFrom-Json | Select-Object -ExpandProperty Instances
