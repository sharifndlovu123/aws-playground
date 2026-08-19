# Testing AWS Skeleton

```bash
aws ec2 run-instances \
--generate-cli-skeleton > skeleton.json
```


output will be a json file


format it to yaml
```bash
yq -oy -p=json skeleton.json > skeleton.yaml
```

## load the yaml file
now we use that skeleton to input values we want 
```bash
aws ec2 run-instances \
--cli-input-yaml file://test.yaml \
--region us-east-1 
```

