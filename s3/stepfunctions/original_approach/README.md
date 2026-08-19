
Image in bucket, to be triggered via eventbridge 

Cloud trail object level tracking or send from s3, directly to event bridge object level data
## Create bucket and enable eventbridge
```sh
aws s3 mb s3://stepfunctions-testing-12345 \
--region us-east-1
```


## enable event bridge communication
```sh
aws s3api put-bucket-notification-configuration \
    --bucket stepfunctions-testing-12345 \
    --notification-configuration '
    {
        "EventBridgeConfiguration" : {
        }    
    }'
```
## check event bridge setttings

## create step function

## create the eventbridge (32:23:45)

## upload image
```
aws s3 cp eldenring.jpg s3://stepfunctions-testing-12345/images
```

## review state machine input and output


## edit event rule. add object key (add event bridge filter , filter based on prefix)
```
{
  "source": ["aws.s3"],
  "detail-type": ["Object Created"],
  "detail": {
    "bucket": {
      "name": ["stepfunctions-testing-12345"]
    },
    "object" : {
      "key" : [{ "prefix": "inputs/" }]
    }
  }
}
```
## edit statemachine and look at the code.
{
  "Comment": "A description of my state machine",
  "StartAt": "Pass",
  "States": {
    "Pass": {
      "Type": "Pass",
      "End": true,
      "ResultPath" : "$.MyNewBucket",
      "OutputPath": "$..bucket.name"
    }
  }
}

## rerun the program


## swap the pass for celeberities face
add aparameters for the program
```
{
  "Comment": "A description of my state machine",
  "StartAt": "RecognizeCelebrities",
  "States": {
    "RecognizeCelebrities": {
      "Type": "Task",
      "Parameters": {
        "Image": {
          "S3Object": {
            "Bucket.$": "$.detail.bucket.name",
            "Name.$": "$.detail.object.key.name"
          }
        }
      },
      "Resource": "arn:aws:states:::aws-sdk:rekognition:recognizeCelebrities",
      "End": true
    }
  }
}
```

add recongiton for permission, give recoknition, permission to s3 full access
go to stepfunctions, go to config, check the iam role
find that role and add permissions, add rekongnition full access and s3 full access or go to bucket policy and add allow rekongition

bucketpolicy sample
```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Principal": {
                "Service": "rekognition.amazonaws.com"
            },
            "Action": [
                "s3:GetObject",
                "s3:ListBucket"
            ],
            "Resource": [
                "arn:aws:s3:::your-bucket-name",
                "arn:aws:s3:::your-bucket-name/*"
            ],
            "Condition": {
                "StringEquals": {
                    "aws:SourceAccount": "your-account-id"
                },
                "ArnLike": {
                    "aws:SourceArn": "arn:aws:rekognition:*:your-account-id:job/*"
                }
            }
        }
    ]
}

```