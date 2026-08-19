
## create buckets
aws s3 mb s3://replication-testing-is-fun-12232-source --region us-east-1
aws s3 mb s3://replication-testing-is-fun-12232-destination --region us-east-2

## enable versioning 
aws s3api put-bucket-versioning --bucket replication-testing-is-fun-12232-source --versioning-configuration Status=Enabled
aws s3api put-bucket-versioning --bucket replication-testing-is-fun-12232-destination --versioning-configuration Status=Enabled


## creation role and policy for s3 replication
- create policy
aws iam create-policy \
    --policy-name S3-Replication-Example \
    --policy-document file://policy.json


"PolicyName": "S3-Replication-Example",
        "PolicyId": "ANPAW3MECVXIZ3SJHHVI5",
        "Arn": "arn:aws:iam::123456789012:policy/S3-Replication-Example",

- create role
aws iam create-role \
    --role-name S3-Replication-Example \
    --assume-role-policy-document file://trust.json

- attach policy 
aws iam attach-role-policy \
    --policy-arn arn:aws:iam::123456789012:policy/S3-Replication-Example \
    --role-name S3-Replication-Example


## turn on bucket replication
aws s3api put-bucket-replication \
    --bucket replication-testing-is-fun-12232-source \
    --replication-configuration file://replication.json

## add ite to bucket to test it

aws s3 rm s3://replication-testing-is-fun-12232-source/1186452.jpg 
aws s3 rm s3://replication-testing-is-fun-12232-destination/1186452.jpg 

aws s3 rb s3://replication-testing-is-fun-12232-source --force
aws s3 rb s3://replication-testing-is-fun-12232-destination --force 