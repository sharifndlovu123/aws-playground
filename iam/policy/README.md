## convert yml to json with cli

Research


## create the policy
```
aws iam create-policy \
--policy-name TestPolicyCreation \
--policy-document policy.json 

```


## TO UPDATE POLICIES
```
aws iam create-policy-version \
    --policy-arn p-examplepolicyid111 \
    --policy-document "{\"Version\":\"2012-10-17\",\"Statement\":{\"Effect\":\"Allow\",\"Action\":\"s3:*\",\"Resource\":\"*\"}}"
```


## attach policy to user
```
aws iam attach-user-policy \
    --policy-arn arn:aws:iam::aws:policy/AdministratorAccess \
    --user-name sharif_ndlovu
```


## convert and update at the same time
```
aws iam create-policy-version \
--policy-arn p-examplepolicyid111 \
--policy-document "(yq -o json policy.yml)" \
--set-as-default
```

In order to follow POLP, limit to specific buckets

# check new bucket permission to ensure it has been added.


## if the policy version list is full telete a policy version.
```
aws iam delete-policy-version \
--policy-arn arn:aws:iam::123456789012:policy/MyPolicy \
--version-id v2
```