aws ec2 describe-instances --output yaml > ec2-instances.yaml
To perform an AWS API request using AWS CLI (e.g., describing EC2 instances), convert the output to YAML format, and then manipulate the data using `yq`, follow these steps:

### 1. Describe EC2 Instances and Get Output in YAML

You can request EC2 instance information from AWS using the AWS CLI and output the response in YAML format. Here’s how you do that:

```bash
aws ec2 describe-instances --output yaml > ec2-instances.yaml
```

This command will fetch details about all EC2 instances in your AWS account and save them as a YAML file (`ec2-instances.yaml`).

### 2. Manipulate the YAML Data Using `yq`

Once you have the `ec2-instances.yaml` file, you can use `yq` to parse and manipulate it. For example:

#### a. Extract Instance IDs

To extract all instance IDs from the YAML file:

```bash
yq '.Reservations[].Instances[].InstanceId' ec2-instances.yaml
```

Output:
```yaml
i-0123456789abcdef0
i-0abcdef1234567890
```

#### b. Extract Specific Properties (Instance Type and Public IP)

To extract the `InstanceType` and `PublicIpAddress` for each instance:

```bash
yq '.Reservations[].Instances[] | {InstanceId: .InstanceId, InstanceType: .InstanceType, PublicIpAddress: .PublicIpAddress}' ec2-instances.yaml
```

Output:
```yaml
InstanceId: i-0123456789abcdef0
InstanceType: t2.micro
PublicIpAddress: 54.123.45.67
---
InstanceId: i-0abcdef1234567890
InstanceType: t2.large
PublicIpAddress: 54.987.65.43
```

#### c. Filter Instances Based on a Tag

Suppose you want to filter instances that have the tag `Environment=production`. You can do this:

```bash
yq '.Reservations[].Instances[] | select(.Tags[] | select(.Key == "Environment" and .Value == "production")) | {InstanceId: .InstanceId, InstanceType: .InstanceType}' ec2-instances.yaml
```

Output:
```yaml
InstanceId: i-0123456789abcdef0
InstanceType: t2.micro
```

### Explanation:
1. **`aws ec2 describe-instances --output yaml`**: This command fetches details of all EC2 instances and outputs them in YAML format.
2. **`yq` commands**: These are used to query the YAML file for specific fields such as `InstanceId`, `InstanceType`, and `PublicIpAddress`, or to filter instances based on tags.

This workflow demonstrates how to integrate AWS CLI with `yq` to efficiently manage and analyze EC2 instance data.




OTHER COMMANDS

aws ec2 describe-vpcs | vpc . -pjson -oy
aws ec2 describe-vpcs | vpc ".Vpcs[].CidrBlock" -pjson -oy
