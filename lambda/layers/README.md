Meant to keep your lambda lean and make it reusable

## cd to python, install faker into subfolder
```bash
pip install faker -t . --no-user
```

## zip the parent folder
```bash
zip -r faker_layer.zip .
```
ensure all the content is under a python file

## create bucket and upload zip layer
```bash
aws s3 mb s3://lambda-layer-testing-bucket-13143412
aws s3 cp faker_layer.zip s3://lambda-layer-testing-bucket-13143412/faker_layer.zip
```


## upload it via cli
```bash
aws lambda publish-layer-version \
    --layer-name faker-py-layer \
    --description "Faker Python Layer" \
    --license-info "MIT" \
    --content S3Bucket=lambda-layer-testing-bucket-13143412,S3Key=faker_layer.zip \
    --compatible-runtimes python3.12
```
the file will have to be provided via a bucket


edit cloudformation temp to have the layer added



# build it
```pwsh
sam build `
--template-file "template.yml"
```

## package it
```pwsh
sam package `
--template-file ".aws-sam/build/template.yaml" `
--output-template-file ".aws-sam/build/packaged.yaml" `
--s3-bucket "lambda-layer-testing-bucket-13143412" `
--s3-prefix "zip-layer-python"

```

# deploy it
```pwsh

echo "== SAM deploy"
sam deploy `
--template-file ".aws-sam/build/packaged.yaml" `
--capabilities "CAPABILITY_IAM" `
--stack-name "layer-package-lambda" `
--config-file "samconfig.toml"
  
```


## chck lambda
Once done, check lambda exists
check for the layer , found under code, then layer,
run test with no values, or dummy values, 