import boto3

BUCKET_NAME = 'the-workplace-basics-s3-bucket-36403737334'
# KEY = 'newsletter_test.pdf'
    
s3 = boto3.client("s3")

response = s3.list_objects_v2(Bucket=BUCKET_NAME)

for obj in response.get("Contents", []):
    print(obj["Key"])


