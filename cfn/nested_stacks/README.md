# Option 1
- The nexted yaml file cna be uploaded onto s3 bucket and referenced on the parent

# Option 2
- inline yaml can be placed as the template



# Step 1 send bucket item to bucket

aws s3 cp s3-bucket.template s3://myrandom-simple-bucket-testing9118573900-992/s3_bucket_template


# Step 2 cloudformation deploy with template.yaml