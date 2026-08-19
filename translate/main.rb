# add document to s3 bucket


# aws s3 cp drivers_license.jpg s3://testing-amazom-rekogniton-12345
require 'aws-sdk-translate'

client   = Aws::Translate::Client.new 
text_to_translate = "Hello, how are you doing today."

begin
  resp = client.translate_text({
    text: text_to_translate,
    source_language_code: 'en',
    target_language_code: 'es'
  })

  puts "Original Text: #{text_to_translate}"
  puts "Translated Text: #{resp.translated_text}"

rescue Aws::Translate::Errors::ServiceError => e
  puts "Error translating text: #{e.message}"
end