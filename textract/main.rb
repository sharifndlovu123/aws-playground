# add document to s3 bucket


# aws s3 cp drivers_license.jpg s3://testing-amazom-rekogniton-12345
require 'aws-sdk-textract'

client   = Aws::Textract::Client.new 
bucket = 'testing-amazom-rekogniton-12345'
photo = 'drivers_license.jpg'

resp = client.analyze_document({
  document: { 
    s3_object: {
      bucket: bucket,
      name: photo
    },
  },
  feature_types: ["TABLES"], # required, accepts TABLES, FORMS, QUERIES, SIGNATURES, LAYOUT
})

puts resp