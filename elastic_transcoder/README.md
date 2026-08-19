## make buckets
```sh
aws s3 mb s3://videos.example12534322 --region us-east-1
```

aws s3 cp video.mp4 s3://videos.example12534322/ac2.mp4

## create pipeline
```sh
aws elastictranscoder create-pipeline \
    --name Default \
    --input-bucket salesoffice.example.com-source \
    --role arn:aws:iam::123456789012:role/Elastic_Transcoder_Default_Role \
    --notifications Progressing="",Completed="",Warning="",Error=arn:aws:sns:us-east-1:111222333444:ETS_Errors \
    --content-config file://content-config.json \
    --thumbnail-config file://thumbnail-config.json \
    --region us-east-1
```
## create job
```sh
aws elastictranscoder create-job \
--pipeline-id 1111111111111-abcde1 \
--inputs file://inputs.json \
--outputs file://outputs.json \
--output-key-prefix "recipes/" \
--user-metadata file://user-metadata.json \
--region us-east-1
```

## get job status
```sh
aws elastictranscoder read-job --id 1533838012294-example --region us-east-1
```

## if erros is permissions based, check for aws transcoder role