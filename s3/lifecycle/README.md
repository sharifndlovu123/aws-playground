# Make s3 bucket

aws s3 mb s3://lifecycle-policy-testing-23924734


## create lifecycle policy config

aws s3api put-bucket-lifecycle --bucket lifecycle-policy-testing-23924734--lifecycle-configuration file://lifecycle.xml


Transition day has to be greater than 30 days