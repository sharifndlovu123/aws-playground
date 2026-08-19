# Step 1: Initialize a Gemfile in your project directory.
# Command: `bundle init`
# This will create a `Gemfile` in your project, which is a manifest for Ruby gems (libraries) that your project depends on.

# Step 2: The `Gemfile` points to RubyGems.
# RubyGems is a package manager for Ruby that hosts all the gems. Your `Gemfile` specifies which gems to install from RubyGems.

# Step 3: Install the gems listed in the `Gemfile`.
# Command: `bundle install`
# This command installs the gems specified in the `Gemfile` and creates a `Gemfile.lock` to ensure consistent gem versions are used.

# Reference: AWS SDK for Ruby documentation
# https://docs.aws.amazon.com/sdk-for-ruby/v3/api/Aws/S3/Bucket.html#create-instance_method

# Required gems
require 'aws-sdk-s3'    # AWS SDK for S3 services
require 'pry'           # pry for debugging
require 'securerandom'  # SecureRandom for generating unique random numbers/strings

# Step 4: Set the bucket name through environment variables.
# In the terminal, run the script with the bucket name set as an environment variable:
# BUCKET_NAME='my-cool-bucket-bundle' bundle exec ruby s3.rb
bucket_name = ENV['BUCKET_NAME']

# Specify the AWS region for the S3 bucket.
region = 'eu-west-1'

# Debugging: Print the bucket name to ensure it has been set correctly.
# This line can be removed after confirming that the environment variable is set properly.
puts bucket_name 

# Step 5: Setup the AWS S3 client.
# The client can be configured with a specific region and credentials.
# If credentials are already set in your environment (e.g., via AWS CLI or IAM role), you can omit the credentials configuration.
client = Aws::S3::Client.new(
  region: region,
  # credentials: credentials, # Uncomment if you need to provide specific credentials
)

# check docs mainly DEBUGGING
# binding.pry

# Step 6: Create a new S3 bucket.
# This command creates a new S3 bucket named "exampletestingbucket" in the specified region.
resp = client.create_bucket({
  bucket: "exampletestingbucket",
  create_bucket_configuration: {
    location_constraint: region
  }
})



# Step 7: Generate a random number of files (between 1 and 6).
# The number of files to be created is randomized for this example.
number_of_files = 1 + rand(6)
puts "number_of_files: #{number_of_files}"

# Step 8: Iterate to create and upload files to S3.
# For each file, a random UUID is generated, and the file is uploaded to the specified S3 bucket.
number_of_files.times.each do |i|
  puts "i: #{i}"
  filename = "file_#{i}.txt"
  output_path = "/tmp/#{filename}"

  # Step 9: Write a UUID to the file.
  File.open(output_path, "w") do |f|
    f.write SecureRandom.uuid
  end

  # Step 10: Upload the file to S3.
  File.open(output_path, 'rb') do |f|
    client.put_object(
      bucket: bucket_name,
      key: filename,
      body: f
    )
  end
end

puts "Operation successful!"
  # step 10: BUCKET_NAME='my-bucket-testing-with-ruby-made-today' bundle exec ruby s3.rb