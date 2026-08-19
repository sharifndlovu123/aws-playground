# RDS for Aurora

## Create the cluster

- Create a DB cluster identifier.
- Set a master username, and either auto-generate a password or set your own.
- Configure cluster storage (Standard or I/O-Optimized).
- Choose the instance configuration and Availability Zone.

## Connectivity

Aurora doesn't allow public connections, so you'll need an EC2 instance in the same VPC to connect to it:

- EC2 instance, t3.micro
- No key pair
- Security group scoped for DB access
- IAM instance role with SSM managed core (use Session Manager to log in — no SSH needed)
- Launch in the same VPC as the cluster

Other settings:

- No Babelfish
- DB authentication: none (password auth)
- Enhanced monitoring: off
- Set a DB name
- No maintenance preference

Once connected to the EC2 instance, connect to the database the same way described in [`rds/basic`](../basic/README.md).

## Serverless variant

An Aurora Serverless setup follows the exact same steps above — just change the capacity configuration to serverless instead of provisioned.
