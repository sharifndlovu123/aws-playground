# OpenSearch

Ruby script exercising an Amazon OpenSearch domain via `main.rb`.

## Run it

```bash
bundle install
ruby main.rb
```

Exit each `pry` breakpoint to step through the script.

## Setting up the OpenSearch domain

1. Open **Amazon OpenSearch Service** in the AWS Console and click **Create domain**.
2. Choose **Development and testing** for a simpler setup.
3. Configure the domain:
   - Domain name (e.g. `my-log-domain`)
   - Latest available OpenSearch version
4. Configure the cluster:
   - Instance type: `t3.small.search`
   - Number of nodes: 1 (development)
   - Data node storage: EBS, General Purpose (SSD), 10 GB (adjust as needed)
5. Set up networking:
   - VPC access: Public access
   - Fine-grained access control: enabled
   - Create a master user (username + password)
6. Configure the access policy. For simplicity you can allow open access (not recommended for production):
   ```json
   {
     "Version": "2012-10-17",
     "Statement": [
       {
         "Effect": "Allow",
         "Principal": { "AWS": "*" },
         "Action": "es:*",
         "Resource": "arn:aws:es:REGION:ACCOUNT_ID:domain/DOMAIN_NAME/*"
       }
     ]
   }
   ```
   Replace `REGION`, `ACCOUNT_ID`, and `DOMAIN_NAME` with your own values.
7. Review and create. Domain creation takes 15-30 minutes.
8. Once active, find the domain endpoint on the domain overview page.

## Streaming logs into OpenSearch

1. Create a CloudWatch Logs group for your logs.
2. In the CloudWatch console: **Logs → Log groups → (your group) → Actions → Stream to Amazon OpenSearch Service**.
3. Select your OpenSearch domain and let it create a new IAM role for CloudWatch to access OpenSearch.
4. Configure the log format and create the subscription.
5. In OpenSearch Dashboards: **Stack Management → Index Patterns → Create index pattern** (e.g. `cwl-*`), select the timestamp field, and create it.
6. Use **Discover** in OpenSearch Dashboards to query and analyze the logs.
7. Optionally set up alerting in OpenSearch Dashboards to notify you of important log events.
