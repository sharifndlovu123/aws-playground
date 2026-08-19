# state machine options
we will send from s3 directly to eventbridge to stepfunctions

# Create a bucket
```pwsh
aws s3 mb s3://stepfunctions-testing-12434
```

# enabale event bridge
```sh
aws s3api put-bucket-notification-configuration \
    --bucket stepfunctions-testing-12434 \
    --notification-configuration '{
    "EventBridgeConfiguration": {
    }
  }'
```

## setup state functions
use cli, we will use console, just se it up to have a pass in the center

## go to eventbridge and create rule
set default buss
pattern form
use s3
object level api call via eventbridge
set it on object created

and set specific bucket name
upload image