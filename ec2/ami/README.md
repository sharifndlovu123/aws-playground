## Create new instance 


# select AMI

## under storage, view advanced settings Encrypted, just a note

## add apache to UserData

# launch instance,

## go actions, create image. view possible settings

## create ami image
```
aws ec2 create-image \
    --instance-id i-1234567890abcdef0 \
    --name "My server" \
    --description "An AMI for my server"
```

## create copy to another region and encypt
```
aws ec2 copy-image \
    --source-region us-east-1 \
    --name ami-name \
    --source-image-id ami-066877671789bd71b \
    --region us-west-2 \
    --encrypted \
```
## 