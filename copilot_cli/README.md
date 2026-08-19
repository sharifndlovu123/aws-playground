VERY ANNOYING SETP AND TOUGH TO SETUP

https://www.youtube.com/watch?v=TTcyhhH2FWE&t=275144s


cloudformation or terraform would be the better approach
## Install AWS Copilot CLI

```sh
brew install aws/tap/copilot-cli
```

## Init a new copilot project

```sh
copilot init
```
add app name
choose alb
service name
give path to ecr file
add port (4567) (depends on setup, fargate 4567)
env name - prod


Path to our Dockerfile
/workspace/AWS-Examples/ecr/app/Dockerfile