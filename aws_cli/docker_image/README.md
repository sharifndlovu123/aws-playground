If you’re using the official AWS CLI Docker image (`amazon/aws-cli`), here are some simple commands you can run. First, ensure you have Docker installed, and the `amazon/aws-cli` image is pulled:

```bash
docker pull amazon/aws-cli
```

You’ll need to provide AWS credentials via environment variables or shared credentials when running the commands inside the container.

### Basic Command Structure:

```bash
docker run --rm -it amazon/aws-cli <aws-cli-command>
```

The `--rm` option removes the container after it finishes executing, and `-it` makes it interactive (useful for running commands with input/output).

### 1. **Check AWS CLI Version**

```bash
docker run --rm -it amazon/aws-cli --version
```

This will output the version of the AWS CLI inside the Docker container, an alternative could be used with aws configure

### 2. **List S3 Buckets**

```bash
docker run --rm -it \
  -e AWS_ACCESS_KEY_ID=<your-access-key-id> \
  -e AWS_SECRET_ACCESS_KEY=<your-secret-access-key> \
  amazon/aws-cli s3 ls
```

This command lists all your S3 buckets. Replace `<your-access-key-id>` and `<your-secret-access-key>` with your AWS credentials.


Option 2 to mount these directories volumes and we are using public.ecr for the image

we take our files under ~/.aws, and clone it onto the machine into /root/.aws

```bash
aws configure
docker run --rm -it \
  -v ~/.aws:/root/.aws \
  public.ecr.aws/aws-cli/aws-cli \
  s3 ls
```

### 3. **Describe EC2 Instances**

```bash
docker run --rm -it \
  -e AWS_ACCESS_KEY_ID=<your-access-key-id> \
  -e AWS_SECRET_ACCESS_KEY=<your-secret-access-key> \
  -e AWS_REGION=<your-region> \
  amazon/aws-cli ec2 describe-instances
```

This command will describe your EC2 instances in the specified region.

### 4. **List Available VPCs**

```bash
docker run --rm -it \
  -e AWS_ACCESS_KEY_ID=<your-access-key-id> \
  -e AWS_SECRET_ACCESS_KEY=<your-secret-access-key> \
  -e AWS_REGION=<your-region> \
  amazon/aws-cli ec2 describe-vpcs
```

This will list all your Virtual Private Clouds (VPCs).

### 5. **Upload a File to S3**

Assuming you have a file called `example.txt` in the current directory, you can upload it to an S3 bucket:

```bash
docker run --rm -it \
  -e AWS_ACCESS_KEY_ID=<your-access-key-id> \
  -e AWS_SECRET_ACCESS_KEY=<your-secret-access-key> \
  -v $(pwd):/aws \
  amazon/aws-cli s3 cp /aws/example.txt s3://your-bucket-name/
```

Explanation:
- `-v $(pwd):/aws` mounts the current directory to `/aws` inside the Docker container so it can access `example.txt`.
- The `s3 cp` command uploads the file to the specified S3 bucket.

### 6. **List Lambda Functions**

```bash
docker run --rm -it \
  -e AWS_ACCESS_KEY_ID=<your-access-key-id> \
  -e AWS_SECRET_ACCESS_KEY=<your-secret-access-key> \
  -e AWS_REGION=<your-region> \
  amazon/aws-cli lambda list-functions
```

This will list all Lambda functions in your AWS account.

### 7. **Run AWS CLI Help**

To get a list of AWS CLI commands, you can use:

```bash
docker run --rm -it amazon/aws-cli help
```

Or for help with a specific command:

```bash
docker run --rm -it amazon/aws-cli ec2 help
```

### Setting Credentials from a Local File

You can mount your local AWS credentials file into the container instead of passing credentials as environment variables. Assuming your credentials are stored in `~/.aws`:

```bash
docker run --rm -it \
  -v ~/.aws:/root/.aws \
  amazon/aws-cli s3 ls
```

This mounts your AWS credentials and config files, allowing the container to authenticate without exposing keys as environment variables.

### Summary:
- Use `docker run --rm -it amazon/aws-cli <aws-cli-command>` to run AWS CLI commands within the Docker container.
- Pass credentials using environment variables or mount the `~/.aws` directory.
- Common commands include listing S3 buckets, describing EC2 instances, uploading files to S3, and listing Lambda functions.