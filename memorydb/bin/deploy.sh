#!/usr/bin/env bash

aws cloudformation deploy \
  --template-file template.yaml \
  --stack-name MyUbuntuEC2Stack  \
  --capabilities CAPABILITY_NAMED_IAM