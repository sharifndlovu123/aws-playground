## create 2 or 1 databases via rds

## Create replication  dms instance, 
dmst3 medium, 
single AZ ipv4
public access
defauly vpc

## create dms endpoints
add source db, 
have ssl required
run test

repeat but set as target endpoint
and test
wait for successful on both
## test connection to db, use tableplus to ensure connection is possible
get host=endpoint rds

## populate with some dummy simple data. , add schema data, then add data



## create migration task
choose migrate existing data
add source,
add target,
add replication
limited lob
drop tables on target
table validation or turn off
active cloudwatch logs
add selection dms rules to json editor, avoid wild card depending on dbs
keep premigration assessment on, requires a bucket (either this or table validation)
setup iamrole (s3 allow all actions) - create policy, then create dms role, ensure policy is inside it
create task

## start it and wait
# depending on how many db made