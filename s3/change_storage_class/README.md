## Create new bucket
```
aws s3 mb s3://pmetadata-testing-withbucket-121212
```


## create a new file and copy it to the bucket

echo "hello mars" > sample.txt

aws s3 cp sample.txt s3://pmetadata-testing-withbucket-121212


## change current file to a new storage class

aws s3 cp sample.txt s3://pmetadata-testing-withbucket-121212 --storage-class STANDARD-IA

<!-- other classes are a bit more challenging. -->


