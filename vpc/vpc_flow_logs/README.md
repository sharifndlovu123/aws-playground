
# vpc flow logs

## create the instance via the template.yaml

deploy the cloudformation template.yaml

# create a simple vpc

10.0.0.0/16
1az
1 public
no endpoints

# go to vpc, create flow log
add name, accept all
select time, 1-10min
select log destination, cloudwatch (log group required) /vpc/flow/log/example
Create role,
    aws service vpc flow flogs, with trust policy
    create policy, allow the following for servicelogs (create, put), specify the log group under arns.
choose role
choose default format
create flow log

## test logs via Live tail test
set filter to flow log

try access the instance site, to build logs
then check
