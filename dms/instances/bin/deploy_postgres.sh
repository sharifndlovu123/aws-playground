#!/usr/bin/env bash

echo "== deploy rds postgres"

aws cloudformation deploy \
--template-file cfn/postgres.yaml \
--stack-name rs-dms-postgres \
--region us-east-1 \
--parameter-overrides VpcId="", Subnets=",," \
--tags Key1=Value1 Key2=Value2