fargate option


1.  create a policy via console, go to json, add text basic task policy
and create execution role


2. create log group
aws logs create-log-group --log-group-name /ecs/fargate-python-test-task --region us-east-1


3. register task def
aws ecs register-task-definition --cli-input-json file://task-def.json

4. deploy container 
```sh
aws ecs create-service --cli-input-json file://serv1.json
aws ecs create-service --cli-input-json file://serv2.json
```

5. ensure cluster ecs env var is inside instance.
run cat /etc/ecs/ecs.config

result : ECS_CLUSTER=aws-ecs-testing2ECSCluster

6. create a policy to ensure the ecs

7. Execute command inside the instance to test the curl , this will take us inside the machine

requires the sessionsmanagerinside our device. use this url for windows
https://s3.amazonaws.com/session-manager-downloads/plugin/latest/windows/SessionManagerPluginSetup.exe

put into web

```sh
app 1
aws ecs execute-command `
--cluster aws-ecs-serviceECSCluster `
--container nginx-test `
--command "/bin/sh" `
--interactive `
--task fa439359f98e4ab0be91d49b7fed9408
```

```sh
app 2
aws ecs execute-command `
--cluster aws-ecs-serviceECSCluster `
--container nginx-test `
--command "/bin/sh" `
--interactive `
--task b6616b4260a344f3a6fc4858704fe2c8
```


IF you get an error find the name here
aws ecs describe-task-definition --task-definition app:10

8. Test the public ip address for app 2
    curl  44.200.234.128

    Test Serivce Connection
    other option we can use the provided address
    app1 = curl http://app-1.basic:8000
    app2 = curl http://app-2.basic:80

check accessible hosts 
```sh
    cat etc/hosts
```



## NB EXECTUE COMMAND REQUIRES THE FOLLOWING SETTINGS
1. taskdef
    "linuxParameters": {
        "initProcessEnabled": true
    }

2. service
    "enableExecuteCommand": true,
    "serviceConnectConfiguration": {
      "enabled": true,
      "namespace": "basic",
      "services": [
          {
              "portName": "app",
              "discoveryName": "app-1",
              "clientAliases": [
                  {
                      "port": 8000
                  }
              ]
          }
      ]
    },