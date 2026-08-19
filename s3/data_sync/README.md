## Create 2 Buckets

```
aws s3api create-bucket \
    --bucket source-datasync12345 \
    --region us-east-1
```

```
aws s3api create-bucket \
    --bucket dest-datasync12345 \
    --region us-east-1
```

## add something into s3 bucket source
```
touch hello.txt
aws s3 cp hello.txt s3://source-datasync12345
```


## create data sync via console lack of examples on cli

# start task and check 