## creat aws cloudwatch logs
aws logs create-log-group --log-group-name my-cloudtrial

## create cloud trial
aws cloudtrail create-trail --name my-trail --s3-bucket-name aws-cloudtrail-logs-123456789012-4dfe3250 --is-multi-region-trail

## update trail for cloudwatch logs
aws cloudtrail update-trail \
--name my-trail \
--s3-bucket-name aws-cloudtrail-logs-123456789012-4dfe3250 \
--cloud-watch-logs-log-group-arn arn:aws:logs:us-east-1:123456789012:log-group:my-cloudtrial:* \
--cloud-watch-logs-role-arn arn:aws:iam::123456789012:role/my-cloud-trail-to-cloud-watch-role

# do some api stuff, create table and random stuff
## review cloudwatch logs