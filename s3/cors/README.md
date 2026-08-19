
WEBSITE_1 - works well

## Create new bucket Owned by main acc
```
aws s3api create-bucket --bucket corstesting-with-bucket1121321 --region us-east-1
```


## block public access

```
aws s3api put-public-access-block \
--bucket corstesting-with-bucket1121321 \
--public-access-block-configuration "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=false,RestrictPublicBuckets=false"
```


## create bucket policy
```
aws s3api put-bucket-policy --bucket corstesting-with-bucket1121321 \
--policy file://policy.json
```


search for static website s3 polccicy
## turn on static website hosting
<!-- https://docs.aws.amazon.com/cli/latest/reference/s3api/put-bucket-website.html -->
```
aws s3api put-bucket-website --bucket corstesting-with-bucket1121321 --website-configuration file://website.json
```


## upload index.html file and include resource that would be cross-orgin
```
aws s3 cp index.html s3://corstesting-with-bucket1121321 
```


## view website and see if the website is there
```
http://corstesting-with-bucket1121321.s3-website-us-east-1.amazonaws.com 
```


WEBSITE_2 - cors test

## Create new bucket Owned by main acc
```
aws s3api create-bucket --bucket corstesting-with-bucket1121321second --region us-east-1
```


## block public access

```
aws s3api put-public-access-block \
--bucket corstesting-with-bucket1121321second \
--public-access-block-configuration "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=false,RestrictPublicBuckets=false"
```


## create bucket policy
```
aws s3api put-bucket-policy --bucket corstesting-with-bucket1121321second \
--policy file://policy2.json
```


search for static website s3 polccicy
## turn on static website hosting
<!-- https://docs.aws.amazon.com/cli/latest/reference/s3api/put-bucket-website.html -->
```
aws s3api put-bucket-website --bucket corstesting-with-bucket1121321second --website-configuration file://website.json
```


## upload index.html file and include resource that would be cross-orgin
```
aws s3 cp hello.js s3://corstesting-with-bucket1121321second
```


## view website and see if the website is there
```
http://corstesting-with-bucket1121321second.s3-website-us-east-1.amazonaws.com 
```

STARTING_ CORS


with cors, remember gets are allowed, post, put and deletes from other domains will require cors
## set Cors on our bucket
```
aws s3api put-bucket-cors --bucket corstesting-with-bucket1121321 --cors-configuration file://cors.json
```


## enable cors on the api gateway directory made
select post,put and delete
deploy api again
## clean up 

09:02:00
for full video view https://youtu.be/c3Cn4xYfxJY?t=32248