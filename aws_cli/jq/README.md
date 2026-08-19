Here's an example using `jq` with a simple JSON file. Let's assume you have a JSON file `data.json` with the following content:

```json
{
  "users": [
    { "id": 1, "name": "John", "age": 30, "city": "New York" },
    { "id": 2, "name": "Jane", "age": 25, "city": "Chicago" },
    { "id": 3, "name": "Bob", "age": 22, "city": "San Francisco" }
  ]
}
```

### Example 1: Extract all user names
To extract the `name` of all users using `jq`:

```bash
cat data.json | jq '.users[].name'
```

Output:
```bash
"John"
"Jane"
"Bob"
```

### Example 2: Extract specific fields (name and city) for each user
To extract the `name` and `city` fields for each user:

```bash
cat data.json | jq '.users[] | {name, city}'
```

Output:
```bash
{
  "name": "John",
  "city": "New York"
}
{
  "name": "Jane",
  "city": "Chicago"
}
{
  "name": "Bob",
  "city": "San Francisco"
}
```

### Example 3: Filter users older than 25
To filter and display users where `age` is greater than 25:

```bash
cat data.json | jq '.users[] | select(.age > 25)'
```

Output:
```bash
{
  "id": 1,
  "name": "John",
  "age": 30,
  "city": "New York"
}
``` 

These examples show how you can use `jq` to parse and filter JSON data efficiently!



## AWS EXAMPLE

Here’s an example using `jq` to parse AWS CLI output. Let’s assume you want to get specific information from the `aws ec2 describe-instances` command.

### Example: Extract Instance IDs and their Public IPs using `jq`

You can run the AWS CLI command to describe instances and then pipe the output to `jq` for parsing:

```bash
aws ec2 describe-instances | jq '.Reservations[].Instances[] | {InstanceID: .InstanceId, PublicIP: .PublicIpAddress}'
```

This will give you a filtered output showing only the `InstanceId` and `PublicIpAddress` for each instance:

Example output:
```json
{
  "InstanceID": "i-0123456789abcdef0",
  "PublicIP": "54.123.45.67"
}
{
  "InstanceID": "i-0abcdef1234567890",
  "PublicIP": "54.987.65.43"
}
```

### Explanation:
- `aws ec2 describe-instances` fetches information about your EC2 instances.
- `jq '.Reservations[].Instances[]'` navigates through the JSON structure returned by the AWS CLI.
- The `{InstanceID: .InstanceId, PublicIP: .PublicIpAddress}` selects and formats only the `InstanceId` and `PublicIpAddress` fields for each instance.

