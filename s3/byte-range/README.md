aws s3 mb s3://range-fun-testing-124234


aws s3api put-object --bucket range-fun-testing-124234 --key hello.txt --body hello.txt


## first check size of file. it will be in bytes

ls -la

## grab object range (we want 0- 15 bytes)
aws s3api get-object --bucket range-fun-testing-124234 --key hello.txt --range bytes=0-4 range.txt