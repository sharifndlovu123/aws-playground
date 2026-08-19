import boto3
import json
from datetime import datetime
import base64
from pprint import pprint
import time

# Initialize Kinesis client
kinesis_client = boto3.client('kinesis')

# Kinesis stream name
stream_name = 'MyKinesisStream'

# Get shard iterator
response = kinesis_client.get_shard_iterator(
    StreamName=stream_name,
    ShardId='shardId-000000000000',  # Replace with your shard ID if different
    ShardIteratorType='TRIM_HORIZON'
)

shard_iterator = response['ShardIterator']


incrementor = 0
while True:
    
    # Get records from the shard
    response = kinesis_client.get_records(
        ShardIterator=shard_iterator,
        Limit=100
    )
    
    pprint(response)
    print("\n")

    # Process the records
    records = response['Records']
    for record in records:
        # Decode and parse the data

        
        # Print the record data
        print(f"Received record: {record['Data']}")
        print(f"Sequence number: {record['SequenceNumber']}")
        print(f"Partition key: {record['PartitionKey']}")
        print(f"Timestamp: {datetime.now().isoformat()}")
        print("-" * 50)

    # Get the next shard iterator
    shard_iterator = response['NextShardIterator']

    # Check if there are no more records
    if not records:
        # Wait for a few seconds before checking again
        time.sleep(5)
        print("No new records. 5 Sec Wait...")
        incrementor += 1
        if incrementor == 3:
            print("No new records after 15 seconds. Exiting.")
            break
        
        
        
# run script python consumer.py