#!/usr/bin/env bash

echo "== deploy rds"

aws cloudformation deploy \
--template-file cfn/mysql.yaml \
--stack-name rs-dms-mysql \
--region us-east-1 \
--parameter-overrides VpcId="", Subnets=",," \
--tags Key1=Value1 Key2=Value2