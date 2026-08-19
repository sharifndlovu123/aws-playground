# Created bucket

aws s3 mb s3://glacier-bucket-testing3848423

## add simple object

echo "Helloworld" > hello.txt
aws s3 cp hello.txt s3://glacier-bucket-testing3848423 --storage-class GLACIER

## now we want to access the file, but it will be tough to do so since its GLACIER So we copy it

aws s3 cp s3://glacier-bucket-testing3848423/hello.txt hello.txt
WILL FAIL|

## restore object

aws s3api restore-object --bucket glacier-bucket-testing3848423 --restore-request Days=1 --key hello.txt

## Once restoration is complete try to copy the file again.

aws s3 cp s3://glacier-bucket-testing3848423/hello.txt hello.txt