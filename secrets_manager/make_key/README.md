## Create a Secret in AWS Secrets Manager
aws secretsmanager create-secret \
    --name my-rds-secret \
    --description "My RDS credentials" \
    --secret-string '{"username":"mydbuser","password":"mypassword"}'

## Retrieve Secret ARN
aws secretsmanager describe-secret --secret-id my-rds-secret --query 'ARN' --output text

## Attach the Secret to Your RDS Instance
aws rds modify-db-instance \
    --db-instance-identifier my-rds-instance \
    --master-user-secret arn:aws:secretsmanager:region:account-id:secret:my-rds-secret \
    --apply-immediately

## Verify Changes
aws rds describe-db-instances --db-instance-identifier my-rds-instance


## describe secret.
aws secretsmanager describe-secret --secret-id MyTestSecret