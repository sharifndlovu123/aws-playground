require 'aws-sdk-s3'
require 'json'

def lambda_handler(event:, context:)
  # Specify the bucket name
  bucket_name = 'chosen-bucket-name'

  # Create an S3 client
  s3 = Aws::S3::Client.new(region: 'us-east-1')

  begin
    # List objects in the bucket
    resp = s3.list_objects_v2(bucket: bucket_name)

    # Print the contents
    puts "Contents of bucket '#{bucket_name}':"
    resp.contents.each do |object|
      puts "- #{object.key} (#{object.size} bytes, last modified: #{object.last_modified})"
    end

    # Return a success message
    { statusCode: 200, body: JSON.generate("Successfully listed bucket contents") }
  rescue Aws::S3::Errors::ServiceError => e
    # Handle any errors
    puts "Error: #{e.message}"
    { statusCode: 500, body: JSON.generate("Error listing bucket contents: #{e.message}") }
  end
end