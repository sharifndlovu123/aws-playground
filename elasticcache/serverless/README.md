## create aws serverless elastic cache 

aws elasticache create-serverless-cache --serverless-cache-name my-cache-ab-32211 --engine redis --major-engine-version 7


## install redis client (Ubtuntu)
sudo apt-get update
sudo apt-get install redis

## connect to instance (ueses endpoint)
redis-cli --h my-cache-ab-32211-x2bx2o.serverless.use1.cache.amazonaws.com:6379

## create a templace yaml to build a ec2 instance. in the same vpc, and ensure security group, they should both be in the same sg. 


## instal redis on the ec2, and add Userdata, add install redis command

<!-- https://redis.io/docs/latest/operate/oss_and_stack/install/install-redis/install-redis-on-linux/ -->
## setup/enable conenction between the two via the console