# create bucket first

aws s3 mb s3://object-tags-testing-3283743823

# upload file

echo "Hello World" > helloworld.txt
aws s3 cp helloworld.txt s3://object-tags-testing-3283743823/helloworld.txt

# apply object tagging
aws s3 put-object-tagging --bucket object-tags-testing-3283743823 --key helloworld.txt --tagging '{"Tagset":[{ "Key": "Hello", "Value": "world" }]}'

# clean up

aws s3 rb s3://object-tags-testing-3283743823 --force
