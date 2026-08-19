import logging
import boto3
import botocore
from botocore.exceptions import ClientError
import requests

class s3_storage:
    """
        S3 storage class.
    """
    BUCKET_NAME = 'the-workplace-basics-s3-bucket-36403737334'
    KEY = 'newsletter_test.pdf'
    


    def fetch_content():
        # Let's use Amazon S3
        s3 = boto3.resource('s3')

    def create_presigned_url(self,bucket_name, object_name, expiration=3600):
        """Generate a presigned URL to share an S3 object

            :param bucket_name: string
            :param object_name: string
            :param expiration: Time in seconds for the presigned URL to remain valid
            :return: Presigned URL as string. If error, returns None.
        """
        
        
        # Generate a presigned URL for the S3 object
        s3_client = boto3.client('s3', config=botocore.config.Config(signature_version='s3v4'))
        print(s3_client)
        try:
            response = s3_client.generate_presigned_url('get_object',Params={'Bucket': bucket_name,'Key': object_name},ExpiresIn=expiration)
        except ClientError as e:
            logging.error(e)
            return None

        print(f"\n\nResult: {response}")
        # The response contains the presigned URL
        return response
    
    def download_file(self,url):
        url = self.create_presigned_url(self.BUCKET_NAME, self.KEY)
        if url is not None:
            response = requests.get(url)
        
        print(f"\nResult: {response}")
        
        
s3 = s3_storage()

print(f"{s3.BUCKET_NAME} {s3.KEY}")
s3.create_presigned_url(bucket_name=s3.BUCKET_NAME,object_name=s3.KEY)