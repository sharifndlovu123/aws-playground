#!/usr/bin/env bash

echo "deploy to cloudformation"

aws cloudformation deploy \
--template-file template.yaml \
--stack-name simple-sns-testing-s2tck \
--region us-east-1 \
--capabilities CAPABILITY_NAMED_IAM

# sam deploy

sam deploy \
--template-file template.yaml \
--stack-name simple-sns-testing-s2tck \
--region us-east-1 \
--capabilities CAPABILITY_NAMED_IAM