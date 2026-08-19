#!/usr/bin/env pwsh

echo "== SAM deploy"
sam deploy `
  --template-file "./.aws-sam/build/template.yaml" `
  --capabilities "CAPABILITY_IAM" `
  --stack-name "api-rest-lambda" 