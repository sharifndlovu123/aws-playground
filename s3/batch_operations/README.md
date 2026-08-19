# create bucket

aws s3 mb s3:/batch-op-testing-12321321

## create 20 files under files with bash script

./bin/create_files.sh

## sync created files to bucket dir

aws s3 sync files/ s3://batch-op-testing-12321321

## create csv file or use put inventory cli (we will use csv)

run make csv script

## go to batch op , create job. select region, select manifest csv,select an operation, set completion report, crate and set policyy + role,

