Here’s a markdown guide on how to create a bucket using AWS CloudFormation via the template, without deploying, and how to import it as an existing resource:

```markdown
# How to Create an S3 Bucket Using a CloudFormation Template (Without Deployment)

Follow the steps below to create an S3 bucket using a CloudFormation template. We will import an existing template into CloudFormation and avoid deploying it at this stage.

## Step 1: Download the CloudFormation Template
- First, ensure you have a CloudFormation template that defines the S3 bucket resource. If you do not have one, create it with basic properties like this:

```yaml
Resources:
  MyS3Bucket:
    Type: AWS::S3::Bucket
    Properties:
      BucketName: your-bucket-name
```

- Download or save this template as `s3-bucket-template.yml` on your local system.

## Step 2: Open AWS CloudFormation Console
1. Navigate to the AWS Management Console.
2. In the **Services** menu, select **CloudFormation**.

## Step 3: Create a New Stack with Existing Resources Import
1. In the CloudFormation console, click on **Create stack**.
2. Choose **With existing resources (import resources)**.
3. Click **Next**.

## Step 4: Upload the CloudFormation Template
1. On the **Specify template** screen, under **Template source**, select **Upload a template file**.
2. Click **Choose file** and upload the `s3-bucket-template.yml` you downloaded.
3. Click **Next**.

## Step 5: Configure the Stack and Bucket Name
1. On the **Specify stack details** screen:
   - **Stack name**: Provide a meaningful name for your CloudFormation stack, e.g., `MyS3BucketStack`.
   - **BucketName**: Ensure you add the **BucketName** parameter with a valid, unique name for your bucket (if not already set in the template).

## Step 6: Confirm and Review
1. Review the details and ensure the bucket name and other configurations are correct.
2. Click **Next**, and if CloudFormation prompts for the bucket name again, provide it.

> **Note**: Since you don't want to deploy immediately, you can stop here or review the template for accuracy before deploying in the future.

## Additional Notes:
- Importing resources allows you to attach existing S3 buckets to the CloudFormation template without redeploying them.
- You can choose to continue with deployment or pause until ready for actual usage.
