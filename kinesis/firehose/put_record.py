from pprint import pprint
import boto3
from botocore.exceptions import ClientError

client = boto3.client('firehose')

try:
    response = client.put_record(
        DeliveryStreamName='aws-firehose-testing-delivery-stream',
        Record={
            'Data': 'Your actual data here'.encode('utf-8')
        }
    )
    print(f"Record sent successfully.")
except ClientError as e:
    print(f"An error occurred: {e}")