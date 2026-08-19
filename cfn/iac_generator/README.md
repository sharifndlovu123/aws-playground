Here's a detailed guide on how to create and import an EC2 instance into AWS CloudFormation while retaining the **default VPC** and other important resources, and exporting your template to an S3 bucket:

---

### **Steps to Create and Import a Simple EC2 Instance into CloudFormation**

#### **1. Create a Simple EC2 Instance:**
   - In the AWS Management Console, go to the **EC2 Dashboard**.
   - Launch a new **EC2 instance**:
     - Select the AMI (e.g., Amazon Linux 2).
     - Choose an instance type (e.g., `t2.micro`).
     - Select the **default VPC** and a subnet within that VPC.
     - Configure other details like security groups, key pairs, and network interfaces.
     - Launch the instance and note its instance ID for later use.

#### **2. Go to AWS CloudFormation:**
   - Open the **CloudFormation** service in your AWS Management Console.

#### **3. Select the IaC (Infrastructure as Code) Generator:**
   - Look for and select the **IaC Generator** option within CloudFormation to scan and create templates from your existing AWS resources.

#### **4. Start a Scan:**
   - Initiate a scan of your AWS environment to detect the existing resources, including the EC2 instance you created.
   - The scan will display resources not yet managed by a CloudFormation stack.

#### **5. Create a CloudFormation Template:**
   - Once the scan completes, create a **CloudFormation template** for the scanned EC2 instance.
   - Modify the template to include a **DeletionPolicy** for resources that should be deleted when the stack is removed:
     ```yaml
     DeletionPolicy: Delete
     ```

#### **6. Select the Scanned EC2 Instance:**
   - In the list of scanned resources, locate your EC2 instance. It will be marked as "**not managed by stack**" because it was manually created.
   - Select the EC2 instance and **include all related resources** (e.g., security groups, key pairs, network interfaces, EBS volumes). This ensures that all dependencies are included and no errors will occur during the import.

#### **7. Ensure Retention of Default Resources:**
   - For **default resources** like the **default VPC** or **default security groups**, modify the CloudFormation template to **retain** them during stack deletion or updates:
     ```yaml
     Resources:
       DefaultVPC:
         Type: AWS::EC2::VPC
         DeletionPolicy: Retain
       DefaultSecurityGroup:
         Type: AWS::EC2::SecurityGroup
         DeletionPolicy: Retain
     ```
   - This ensures that resources such as the **default VPC**, **default subnets**, and **default security groups** will not be deleted or modified when the stack is deleted or updated.

#### **8. Import Resources into CloudFormation Stack:**
   - After generating the CloudFormation template, go to the **CloudFormation Dashboard**.
   - Select **Create Stack** > **With Existing Resources (Import Resources)**.
   - Upload the generated CloudFormation template and begin the process to import the manually created EC2 instance into the new CloudFormation stack.
   - Follow the prompts to finalize the import of your resources.

#### **9. Export Your CloudFormation Template to an S3 Bucket:**
   - Once the template is generated, you can export it to an S3 bucket:
     1. Go to the **S3 service** in the AWS Management Console.
     2. Create a new bucket or use an existing one.
     3. In the CloudFormation Console, navigate to the **Template** section.
     4. Select the **Export** option and choose **S3 bucket** as the export destination.
     5. Provide the bucket name and export the template.

     Alternatively, you can use the AWS CLI to export the template to an S3 bucket:

     ```bash
     aws cloudformation get-template --stack-name <your-stack-name> --output text > template.yaml
     aws s3 cp template.yaml s3://your-bucket-name/
     ```

---

### **Sample Template Snippet**
Here’s a sample template snippet that retains default resources and ensures correct DeletionPolicy settings:

```yaml
AWSTemplateFormatVersion: "2010-09-09"
Resources:
  MyEC2Instance:
    Type: AWS::EC2::Instance
    Properties:
      InstanceType: t2.micro
      KeyName: my-key-pair
      ImageId: ami-0c55b159cbfafe1f0
      NetworkInterfaces:
        - AssociatePublicIpAddress: true
          DeviceIndex: 0
          SubnetId: subnet-abc123
          GroupSet:
            - Ref: DefaultSecurityGroup
    DeletionPolicy: Delete

  DefaultVPC:
    Type: AWS::EC2::VPC
    DeletionPolicy: Retain

  DefaultSecurityGroup:
    Type: AWS::EC2::SecurityGroup
    DeletionPolicy: Retain
```
