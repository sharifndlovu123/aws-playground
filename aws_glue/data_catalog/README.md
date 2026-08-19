## create bucket
aws s3 mb s3://glue-data-testing-catalog-12344556

## download data file

link https://catalog.data.gov/dataset/electric-vehicle-population-data
```sh
curl https://data.wa.gov/api/views/f6w7-q2d2/rows.csv?accessType=DOWNLOAD -o data/vehicle.csv
```

## upload data to csv
```
aws s3 cp data/vehicle.csv s3://glue-data-testing-catalog-12344556/data/vehicle.csv
```



BEST SOLUTION TO DO THIS IS TO USE THE CRAWLER AND API, Doing it on the console would force us to add the schema of the data
## aws glue database
aws glue create-database --database-input Name=myDatabase

## create iam role
aws iam create-role \
    --role-name MyGlueServiceRole \
    --assume-role-policy-document trust_policy.json

aws iam put-role-policy \
    --role-name MyGlueServiceRole \
    --policy-name GlueServiceRoleCrawlerAnds3 \
    --policy-document policy.json


## attach policy to iam
aws iam attach-role-policy \
    --policy-arn arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole \
    --role-name MyGlueServiceRole    


## create glue crawler
aws glue create-crawler \
--name my-on-demand-crawler \
--role MyGlueServiceRole \
--database-name myDatabase \
--targets '{"S3Targets": [{"Path": "s3://glue-data-testing-catalog-12344556/data/vehicle.csv"}]}' \
--classifiers []

## run crawler on console
## once complete, check log events
## go to databases and we should have a new table, with the schema


## now set up an etl job (visual studio)
select aws glue data catalog
go to transform add filter
configure filter and catalog
add conditon and do a data preview with role

additional add drop fields
add uuid to make each item unique if they look the same for most

check job details to save it
go to job run monitoring to see jobs
or view run details

add output for the job


## clean up
delete job
delete catalog table
delete catalog db
delete crawler

empty buckets
delete bucket

aws s3 rb s3://aws-glue-assets-123456789012-us-east-1 --force