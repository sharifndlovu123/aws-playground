## Create new bucket Owned by main acc
```
aws s3api create-bucket --bucket policytesting-with-bucket --region us-east-1
```


## create new bucket polciy add it with json # user should be from other acc.
```
aws s3api put-bucket-policy --bucket policytesting-with-bucket --policy file://policy.json
```


<!-- IMPORTANT, if the IAM identity and AWS s3 bucket belong to different AWS accounts. You need to gract access to both the IAM policy and bucket policy  -->

## double check and ensure bucket policy is showing.

## try add a object into the bucket from another acc.
```
touch bootcamp.txt
aws s3 cp bootcamp.txt s3://policytesting-with-bucket
aws s3 ls s3://policytesting-with-bucket

```
## clean up 