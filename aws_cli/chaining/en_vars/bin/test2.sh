#!/bin/bash

export VPC_ID=$(
    aws ec2 describe-vpcs \
    --region us-east-1 \
    --query Vpcs[0].VpcId \
    --filters Name=isDefault,Values=true \
    --output text
)
echo "VPC ID: $VPC_ID"


