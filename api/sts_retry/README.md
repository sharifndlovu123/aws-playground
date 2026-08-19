## create user with no permission and generate access keys out
```
aws iam create-user \
--user-name sts-machine-user
```
returns

{
    "User": {
        "Path": "/",
        "UserName": "sts-machine-user",
        "UserId": "AIDAW3MECVXITUBYN4S4G",
        "Arn": "arn:aws:iam::123456789012:user/sts-machine-user",
        "CreateDate": "2024-08-27T11:24:51+00:00"
    }
}

get access keys
```
aws iam create-access-key \
--user-name sts-machine-user \
--output table
```

returns

{
    "AccessKey": {
        "UserName": "sts-machine-user",
        "AccessKeyId": "AKIAIOSFODNN7EXAMPLE",
        "Status": "Active",
        "SecretAccessKey": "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",
        "CreateDate": "2024-08-27T11:27:01+00:00"
    }
}


## use aws configure to use the new keys
```
aws configure , add keys
```

## get current identity
```
aws sts get-caller-identity

try call s3 bucket, to test access fail (aws s3 ls)
```

<!-- Require a role first -->
we will use cloudformation
## create a role , that will access a new resource
```
make a template yaml and provide the policy and role
create a deploy file for the template.yaml
```


our template will provide access to a bucket, given to a specific role

## use new user credentials and assume role
give permissions to assume role first
```
aws iam put-user-policy \
--user-name sts-machine-use \
--policy-name stsAssumePolicy \
--policy-document policy.json

```

```
aws sts assume-role \
--role-arn arn:aws:iam::123456789012:role/my-sts-fun-stack-fixed-StsRole-tfgOBofXGgE8 \
--role-session-name s3-sts-dun
--profile sts
```


## test s3 access
aws s3 ls


# delete user and policy

delete policy
aws iam delete-policy \
    --policy-arn arn:aws:iam::123456789012:policy/MySamplePolicy

delete key
aws iam delete-access-key \
--access-key-id AKIAIOSFODNN7EXAMPLE \
--user-name sts-machine-user

delete user
aws iam delete-user \
 --user-name sts-machine-user