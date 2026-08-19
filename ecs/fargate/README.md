fargate option


1.  create a policy via console, go to json, add text basic task policy
and create execution role

/ecs/fargate-nginx-test-task
2. create log group
aws logs create-log-group --log-group-name /ecs/fargate-python-test-task --region us-east-1

2. create log group
aws logs create-log-group --log-group-name /ecs/fargate-nginx-test-task --region us-east-1

3. register task def
aws ecs register-task-definition --cli-input-json file://task-def.json

4. deploy container 
aws ecs create-service --cli-input-json file://serv.json

5. ensure cluster ecs env var is inside instance.
run cat /etc/ecs/ecs.config

result : ECS_CLUSTER=aws-ecs-testing2ECSCluster

6. create a policy to ensure the ecs

