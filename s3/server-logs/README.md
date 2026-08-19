## creates two buckets

aws s3 mb s3://server-logs-source-bucket-124322
aws s3 mb s3://server-logs-dest-bucket-124322

# Create Logs folder for the destination bucket

aws s3api put-object --bucket server-logs-dest-bucket-124322 --key Logs/

### Turn on logging for the source bucket
aws s3api put-bucket-logging --bucket server-logs-source-bucket-124322 --bucket-logging-status file://logging.json

### Allow source buckets to put data into this bucket
aws s3api put-bucket-policy --bucket server-logs-dest-bucket-124322 --policy file://policy.json 

## Source Data
echo "Hello World" > hello.txt
aws s3 cp hello.txt s3://server-logs-source-bucket-124322/hello.txt

echo "Hello Mars" > hello_mars.txt
aws s3 cp hello_mars.txt s3://server-logs-source-bucket-124322/hello_mars.txt

echo "Hello Moon" > hello_moon.txt
aws s3 cp hello_moon.txt s3://server-logs-source-bucket-124322/hello_moon.txt

## download access logs
aws s3 sync s3://server-logs-dest-bucket-124322/Logs/ Logs/

## Query via Athena
set up a bucket for placing amazon athena results
aws s3 mb s3://athena-results-ab-64363

add bucket via query editor, and allow permissions via console
go to editor run the query below 
### Execute the following isinide athena query
```sql
CREATE DATABASE s3_access_logs_db
```

```sql
CREATE EXTERNAL TABLE `s3_access_logs_db.mybucket_logs`(
  `bucketowner` STRING, 
  `bucket_name` STRING, 
  `requestdatetime` STRING, 
  `remoteip` STRING, 
  `requester` STRING, 
  `requestid` STRING, 
  `operation` STRING, 
  `key` STRING, 
  `request_uri` STRING, 
  `httpstatus` STRING, 
  `errorcode` STRING, 
  `bytessent` BIGINT, 
  `objectsize` BIGINT, 
  `totaltime` STRING, 
  `turnaroundtime` STRING, 
  `referrer` STRING, 
  `useragent` STRING, 
  `versionid` STRING, 
  `hostid` STRING, 
  `sigv` STRING, 
  `ciphersuite` STRING, 
  `authtype` STRING, 
  `endpoint` STRING, 
  `tlsversion` STRING,
  `accesspointarn` STRING,
  `aclrequired` STRING)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.serde2.RegexSerDe' 
WITH SERDEPROPERTIES ( 
  'input.regex'='([^ ]*) ([^ ]*) \\[(.*?)\\] ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) (\"[^\"]*\"|-) (-|[0-9]*) ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) (\"[^\"]*\"|-) ([^ ]*)(?: ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*))?.*$') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.mapred.TextInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION
  's3://server-logs-dest-ab-4242/Logs/'
```


## NOW that we have our data setup . we can make queries about our data .


## 
arn:aws:iam::982383527471:user/andrewbrown


```sql
SELECT bucket_name, key, operation
FROM s3_access_logs_db.mybucket_logs 
WHERE requester='arn:aws:iam::982383527471:user/andrewbrown';
```


### clean up
aws s3 rb s3://server-logs-source-bucket-124322 --force
aws s3 rb s3://server-logs-dest-bucket-124322 --force