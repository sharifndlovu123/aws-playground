Allows us to override the endpoint to anything else we want

# https://docs.aws.amazon.com/general/latest/gr/s3.html
# create bucket 
aws s3 mb s3://endpoint-test-ab-5121 --region us-east-1


# upload file to s3 with standard endpoint
touch standard.txt
aws s3 cp standard.txt s3://endpoint-test-ab-5121 --endpoint-url https://s3.us-east-1.amazonaws.com

# upload file to s3 with dualstack endpoint
touch dualstack.txt
aws s3 cp dualstack.txt s3://endpoint-test-ab-5121 --endpoint-url https://s3.dualstack.us-east-1.amazonaws.com



# cleanup

aws s3 rb s3://simple-object-locking-test --force