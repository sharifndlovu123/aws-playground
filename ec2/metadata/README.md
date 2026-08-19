Thank you for providing this information. I'll rewrite it to make it clearer and more structured. Here's a better version of the instructions:

## Accessing EC2 Instance Metadata

### 1. Create an EC2 Instance

- Launch a new EC2 instance.
- Ensure that "Metadata accessible" is enabled.
- Choose between IMDSv1 or IMDSv2.
- Add a key pair to enable SSH access.

### 2. Access Instance Metadata (IMDSv1)

Once connected to your instance via SSH:

1. Retrieve all metadata categories:
   ```
   curl http://169.254.169.254/latest/meta-data/
   ```

2. Query specific information (e.g., public IPv4 address):
   ```
   curl http://169.254.169.254/latest/meta-data/public-ipv4
   ```

### 3. Switch to IMDSv2

Modify instance metadata options to use IMDSv2:

```bash
aws ec2 modify-instance-metadata-options \
    --instance-id i-1234567898abcdef0 \
    --http-tokens required \
    --http-endpoint enabled \
    --region us-east-1
```

Run this command in Git Bash or your preferred CLI.

### 4. Test IMDSv2 Access

Try to access metadata without a token:

```sh
curl http://169.254.169.254/latest/meta-data/public-ipv4
```

You should receive an "unauthorized" response.

### 5. Create and Use IMDSv2 Token

1. Generate a token:
   ```bash
   TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
   ```

2. Verify the token:
   ```
   echo $TOKEN
   ```

3. Use the token to retrieve metadata:
   ```bash
   curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/public-ipv4
   ```

Note: If the token creation fails, refer to the AWS documentation for the most up-to-date method to retrieve instance metadata using IMDSv2.
