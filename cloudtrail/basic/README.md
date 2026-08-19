## create bucket fpr trial
```
aws s3 mb s3://testingbucket-cloudtrail
```

## create cloud trail, trail
```sh
aws cloudtrail create-trail --name testingtrial --s3-bucket-name testingbucket-cloudtrail --region us-east-1
```

## create bucket polic to allow put
```
aws s3api put-bucket-policy --bucket testingbucket-cloudtrail --policy file://policy.json
```

## start cloudtrail logging
```
aws cloudtrail start-logging --name testingtrial
```

## copy item and add it to bucket
```
aws s3 cp policy.json s3://testingbucket-cloudtrail/test
```
aws s3 rb s3://stepfunctions-testing-12345 --force