

echo "=== deploying codepipeline cfn ==="

aws cloudformation deploy \
--stack-name "simple-bucket-for-code-pipeline-v1-" \
--template-file ./aws/cfn/bucket.yaml \
--capabilities CAPABILITY_NAMED_IAM \
--region us-east-1 


aws cloudformation deploy \
--stack-name "code-pipeline-v1-" \
--template-file ./aws/cfn/template.yaml \
--capabilities CAPABILITY_NAMED_IAM \
--region us-east-1 

