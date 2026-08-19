# local stack setup

## Ensure you add your auth

```bash
$env:LOCALSTACK_AUTH_TOKEN="<YOUR_AUTH_TOKEN>"; localstack start
env LOCALSTACK_AUTH_TOKEN="ls-LExuKoCo-6923-9901-bune-QomUYirO5aba"
```

## to start program run the following

```bash
ensure docker os turned on
docker network create localstack
localstack start
^C


```

Once running get the localhost endpoint and make use of that
http://127.0.0.1:4566

ie

## test service mock s3 buckts

```bash
aws s3 ls --endpoint-url http://127.0.0.1:4566
aws s3 mb s3://aws.amazon.com --endpoint-url http://127.0.0.1:4566
```

## set global endpoint via envar

```bash
export AWS_ENDPOINT_URL_S3="http://127.0.0.1:4566"
```

## setting endpoints via SDKs

### Python Sample

```py
# boto allows global use
import boto3

s3_client = boto3.client(
    's3',
    region_name="us-east-1", f
    endpoint_url='http://127.0.0.1:4566'
)

s3_client.create_bucket(Bucket='google.com')
```

### Ruby Sample

```ruby
require 'aws-sdk-s3'

aws.config.update({
    region: "us-east-1",
    credentials: Aws::Credentials.new('Access-key-id','Secret-access-key')
})

s3_client = Aws::S3::Client.new(
    endpoint: 'http://127.0.0.1:4566',
    force_path_style: true
)

```

##
