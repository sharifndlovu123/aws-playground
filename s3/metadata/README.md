## Create new bucket
```
aws s3 mb s3://pmetadata-testing-withbucket-121212
```


## create a new file 

echo "hello mars" > sample.txt

## upload file with metadata
<!-- always have a forward slash at the end -->
```
aws s3api put-object --bucket prefixes-testing-withbucket-121212 key-- sample.txt --body sample.txt --metadata Planet=Mars
```

## view meta data from head-object
```
aws s3api put-object --bucket prefixes-testing-withbucket-121212 key-- sample.txt 
```


## empty bucket then delete bucket with se