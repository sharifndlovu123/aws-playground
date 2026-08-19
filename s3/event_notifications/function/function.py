import json

def lambda_handler(event, context):
    # Print the entire event for debugging purposes
    print("Received event: " + json.dumps(event, indent=2))
    
    # Extract S3 event details
    # for record in event['Records']:
    #     s3 = record['s3']
    #     bucket_name = s3['bucket']['name']
    #     object_key = s3['object']['key']
        
    #     # Print details of the S3 event
    #     print(f"Bucket: {bucket_name}")
    #     print(f"Object Key: {object_key}")

    return {
        'statusCode': 200,
        'body': json.dumps('S3 event processed successfully!')
    }

## in order to change function content , change file name