require 'pry'
require 'aws-sdk-sqs'
require 'aws-sdk-s3'
require 'ox'

current_dir = Dir.pwd

# Navigate to the directory where the Terraform is located and get the output
queue_url = `cd .. && terraform output -raw queue_url`

# Return to the original directory
Dir.chdir(current_dir)

sqs_client = Aws::SQS::Client.new
s3_client = Aws::S3::Client.new


resp = sqs_client.receive_message({
  queue_url: queue_url, # required
  attribute_names: ["All"], # accepts All, Policy, VisibilityTimeout, MaximumMessageSize, MessageRetentionPeriod, ApproximateNumberOfMessages, ApproximateNumberOfMessagesNotVisible, CreatedTimestamp, LastModifiedTimestamp, QueueArn, ApproximateNumberOfMessagesDelayed, DelaySeconds, ReceiveMessageWaitTimeSeconds, RedrivePolicy, FifoQueue, ContentBasedDeduplication, KmsMasterKeyId, KmsDataKeyReusePeriodSeconds, DeduplicationScope, FifoThroughputLimit, RedriveAllowPolicy, SqsManagedSseEnabled
  message_system_attribute_names: ["All"], # accepts All, SenderId, SentTimestamp, ApproximateReceiveCount, ApproximateFirstReceiveTimestamp, SequenceNumber, MessageDeduplicationId, MessageGroupId, AWSTraceHeader, DeadLetterQueueSourceArn
  # message_attribute_names: ["MessageAttributeName"],
  max_number_of_messages: 8,
  visibility_timeout: 10,
  wait_time_seconds: 10,
  # receive_request_attempt_id: "String",
})


# as we recieve messages we will need to delete them

raise "no messages found" if resp.messages.size.zero?
resp.messages.each do |message|
  data = JSON.parse(message.body)
  data['Records'].each do |record|

    bucket_name = record['s3']['bucket']['name']
    object_key = record['s3']['object']['key']

    
    s3_resp = s3_client.get_object({
      bucket: bucket_name, 
      key: object_key,
    })

    s3_data = JSON.parse(s3_resp.body.string)
    puts s3_data.inspect

    sqs_resp = sqs_client.delete_message({
      queue_url: queue_url, # required
      receipt_handle: message.receipt_handle # required
    })
  end
end
# bundle exec ruby queue.rb

