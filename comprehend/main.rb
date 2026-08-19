require 'aws-sdk-comprehend'
require 'pry'

sqs_client =Aws::Comprehend::Client.new
text = "Hello world this is andre brown testing comprehend to see what results will be provided. i heard it it trash and very bad"

resp = sqs_client.detect_sentiment({
  text: text,
  language_code: 'en'
})

puts resp

# Run
# bundle exec ruby main.rb