Here's a reworded version of the steps:

Step 1: EC2 Instance Creation
Create a basic EC2 instance with Amazon Linux 2. Ensure it has Systems Manager (SSM) enabled for remote login.

Step 2: User Data Configuration
Add the following script to the EC2 instance's user data:

```bash
#!/bin/bash

su ec2-user
sudo yum update -y
sudo yum install -y httpd

echo "<html><body><h1>Welcome to the Apache Web Server on EC2</h1></body></html>" > /var/www/html/index.html

systemctl start httpd
systemctl enable httpd
```

Step 3: Security Group Configuration
Set up a security group and allow inbound traffic on port 80 from all sources.

Step 4: Instance Verification
Access the instance and confirm the presence of the HTML file:

```
sudo su - ec2-user
ls -la
# Look for index.html in the output
```

Step 5: AMI Creation
Generate an Amazon Machine Image (AMI) from the EC2 instance, opting for gp3 storage for cost-efficiency.

Step 6: CodeDeploy Application Setup
1. Create a new CodeDeploy application
2. Specify application name and select EC2 as the platform
3. Configure the deployment group:
   - Assign a name
   - Set up the service role (refer to AWS documentation for correct policies)
   - Choose in-place deployment
   - Select the EC2 instance
   - Tag the instance with "App - CD" in EC2 console
   - Create an appspec.yaml file
   - Select "All at once" deployment
   - Disable load balancer
   - Finalize creation

Step 7: appspec.yaml Configuration
Create an appspec.yaml file with the following content:

```yaml
version: 0.0
os: linux
files:
  - source: /
    destination: /revision
permissions:
  - object: /var/www
    owner: ec2-user
    group: ec2-user
hooks:
  AfterInstall:
    - location: update_app.sh
      timeout: 6
      runas: ec2-user
  ApplicationRestart:
    - location: restart_app.sh
      timeout: 6
      runas: ec2-user
```

Create the following script files:

restart_app.sh:
```bash
sudo systemctl start httpd
```

update_app.sh:
```bash
rm /var/www/html/index.html
cp /revision/index.html /var/www/html/index.html
```

Step 8: Source Code Preparation
Option 1 (GitHub):
1. Create a GitHub repository
2. Include all project files, appspec.yaml, and script files mentioned in hooks

Option 2 (S3):
1. Zip the root folder containing all necessary files
2. Create an S3 bucket
3. Use CLI to copy the zip file to S3
4. Specify the S3 bucket path in the revision location

Step 9: IAM Role Configuration
1. Create an IAM role named "MyCodeDeployRole" with SSM and CodeDeploy agent permissions
2. Assign this role to the EC2 instance

Step 10: CodeDeploy Agent Installation
Install the CodeDeploy agent on the EC2 instance (refer to AWS documentation for instructions)

Step 11: Deployment Initiation
Return to CodeDeploy, add a deployment description (e.g., "deploy v2"), and start the deployment process.

