
## Builkd Image
```
docker build -t app .
```


## create an ECR (Elastic container registry) repo
```
aws ecr create-repository \
    --repository-name project-a/sample-repo \
    --image-scanning-configuration scanOnPush=true
```

## login to ERC
```
aws ecr get-login-password \
    --region <region> \
| docker login \
    --username AWS \
    --password-stdin <aws_account_id>.dkr.ecr.<region>.amazonaws.com

```  

## start upload
```
run container registery, commands
```

## copy uri and add it to register job



## register a job

```
aws batch register-job-definition 
--job-definition-name sleep30 
--type container 
--container-properties '{ 
    "image": "uri", "vcpus": 1, "memory": 128, "command": [ "sleep", "30"]
    }'
```

## create a queue or change json or create a compute env
```
aws batch create-job-queue 
--cli-input-json file://<path_to_json_file>/HighPriority.json
```

## Submit a Job
```
aws batch submit-job --job-name example --job-queue HighPriority  --job-definition sleep60
```