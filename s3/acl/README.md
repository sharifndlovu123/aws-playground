## requires another AWS account, you can make another or use organaizations to add another
<!-- https://docs.aws.amazon.com/cli/latest/reference/s3api/put-public-access-block.html -->


## Create new bucket
```
aws s3api create-bucket --bucket acltesting-withj-bucket --region us-east-1
```

## change bucket property
change block public access off, and allow acl access.
we will use cli commands not the ui.

```
aws s3api put-public-access-block \
--bucket acltesting-withj-bucket \
--public-access-block-configuration "BlockPublicAcls=false,IgnorePublicAcls=false,BlockPublicPolicy=true,RestrictPublicBuckets=true"
```

## to enable acl, it requires bucket ownership enforced. (enable acl)
<!--  choose a ownership option -->
```
aws s3api put-bucket-ownership-controls \
--bucket acltesting-withj-bucket \
--ownership-controls="Rules=[{ObjectOwnership=BucketOwnerPreferred}]"
```

## view block access 

```
aws s3api put-public-access-block \
--bucket acltesting-withj-bucket \
```


## now we can set acls to allow user from another account
Add grantee to allow other accounts (use canonical user id)
then provide permissions such as list,write,read or write
con

<!-- How to find canonical user id easily -->
aws s3api list-buckets --query Owner.ID --output text

<!-- or check security credentials under IAM management -->
copy id

<!-- for easier use we will impelment it with a access policy, use json or xml -->
```
aws s3api put-bucket-acl --bucket MyBucket \
--access-control-polcy file://policy.json
```
<!-- https://docs.aws.amazon.com/AmazonS3/latest/userguide/acl-overview.html -->

## access the bucket from the second account
use the command shell 
```
aws s3 ls s3://bucketname <!-- display bucket content -->
touch bootcamp.txt <!-- create simple textfile -->
aws s3 cp bootcamp.txt s3://bucketname <!-- copy textfile to bucket -->
aws s3 ls s3://bucketname
```


## clean up delete bucket