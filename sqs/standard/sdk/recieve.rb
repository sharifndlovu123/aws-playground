
require 'aws-sdk-sqs'
require 'json'


client = Aws::SQS::Client.new()

begin
  # resp = client.send_message({
  # queue_url: "https://sqs.us-east-1.amazonaws.com/123456789012/SampleQueue", # required
  # message_body: "this is just a testing trial", # required
  # delay_seconds: 1,
  # message_attributes: {
  #   "String" => {
  #     string_value: "Fruit",
  #     data_type: "String", # required
  #   },
  # },

  # # message_deduplication_id: "String",
  # # message_group_id: "String",
  # })

  resp = client.receive_message({
  queue_url: "https://sqs.us-east-1.amazonaws.com/123456789012/SampleQueue", # required
  attribute_names: ["All"], # accepts All, Policy, VisibilityTimeout, MaximumMessageSize, MessageRetentionPeriod, ApproximateNumberOfMessages, ApproximateNumberOfMessagesNotVisible, CreatedTimestamp, LastModifiedTimestamp, QueueArn, ApproximateNumberOfMessagesDelayed, DelaySeconds, ReceiveMessageWaitTimeSeconds, RedrivePolicy, FifoQueue, ContentBasedDeduplication, KmsMasterKeyId, KmsDataKeyReusePeriodSeconds, DeduplicationScope, FifoThroughputLimit, RedriveAllowPolicy, SqsManagedSseEnabled
  message_system_attribute_names: ["All"], # accepts All, SenderId, SentTimestamp, ApproximateReceiveCount, ApproximateFirstReceiveTimestamp, SequenceNumber, MessageDeduplicationId, MessageGroupId, AWSTraceHeader, DeadLetterQueueSourceArn
  message_attribute_names: ["MessageAttributeName"],
  max_number_of_messages: 10,
  visibility_timeout: 1,
  wait_time_seconds: 1,
  receive_request_attempt_id: "String",
})

  puts JSON.pretty_generate(resp.to_h)  
  puts "Success"
rescue => e
  
  puts e.inspect
end



# run program bundle exec ruby send.rb