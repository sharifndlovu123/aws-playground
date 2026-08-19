
require 'aws-sdk-sqs'


client = Aws::SQS::Client.new()

begin
  resp = client.send_message({
  queue_url: "https://sqs.us-east-1.amazonaws.com/123456789012/SampleQueue", # required
  message_body: "wow ts actually workingl", # required
  delay_seconds: 1,
  message_attributes: {
    "String" => {
      string_value: "Money Money",
      data_type: "String", # required
    },
  },

  # message_deduplication_id: "String",
  # message_group_id: "String",
  })

  puts "Success"
rescue

  puts "Failed to complete"
end



# run program bundle exec ruby send.rb