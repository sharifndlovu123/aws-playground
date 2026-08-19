Simple CloudFormation template that creates an Auto Scaling Group (ASG) with a Creation Policy:

Key points about this template:

1. It creates a Launch Template (`MyLaunchTemplate`) that defines the instance configuration for the ASG.

2. The Auto Scaling Group (`MyAutoScalingGroup`) is configured with:
   - Minimum size of 1 instance
   - Maximum size of 3 instances
   - Desired capacity of 2 instances
   - Uses the Launch Template we defined
   - Specifies two subnets where instances can be launched (replace with your actual subnet IDs)

3. The Creation Policy is applied to the ASG:
   - It waits for 2 successful signals (matching the desired capacity)
   - It has a timeout of 15 minutes (PT15M)

4. The UserData script in the Launch Template is very simple. In a real-world scenario, you'd typically include commands here to install and configure your application, and then send a success signal to CloudFormation.

To make this template work with the Creation Policy, you would need to modify the UserData script to send a signal to CloudFormation when the instance is ready. Here's an example of how you might do that:

```yaml
UserData: 
  Fn::Base64: !Sub |
    #!/bin/bash
    yum update -y
    yum install -y aws-cfn-bootstrap
    /opt/aws/bin/cfn-signal -e $? --stack ${AWS::StackName} --resource MyAutoScalingGroup --region ${AWS::Region}
```

Remember to replace the subnet IDs with your actual subnet IDs, and ensure the AMI ID is correct for your region.
