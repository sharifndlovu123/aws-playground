import boto3

personalize_runtime = boto3.client('personalize-runtime')

campaign_arn = ""
user_id = "" 
item_id = ""
# specific user id of an item

resp = personalize_runtime.get_recommentations(
    campaignArn=campaign_arn,
    userId=user_id,
    itemId=item_id
)

for item in resp['itemList']:
    print(resp)
    print(f"Item ID: {item['itemid']} Score: {item.get('score','N/A')}")