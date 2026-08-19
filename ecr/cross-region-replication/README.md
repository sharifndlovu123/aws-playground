# Enabling Cross-Region Replication for Amazon ECR

This document provides step-by-step instructions to enable cross-region replication for Amazon Elastic Container Registry (ECR) using the AWS Management Console.

## Steps to Enable Cross-Region Replication

1. **Log in to the AWS Management Console**
   - Go to the [AWS Management Console](https://aws.amazon.com/console/).

2. **Navigate to ECR**
   - In the AWS Management Console, type **"ECR"** in the search bar and select **Elastic Container Registry** from the services list.

3. **Select Your Repository**
   - Click on the repository for which you want to enable cross-region replication.

4. **Go to the Replication Tab**
   - In the repository details, look for the **Replication** tab. Click on it.

5. **Enable Cross-Region Replication**
   - Click on **Edit** or **Enable replication** (the wording may vary).
   - You will be prompted to configure the replication settings.

6. **Choose the Destination Regions**
   - Select the regions to which you want to replicate the images. You can choose multiple regions as required.
   - Review the replication rules and policies.

7. **Set Permissions (if needed)**
   - Ensure that the necessary IAM permissions are set up to allow ECR to replicate images to the selected regions. This may involve creating a resource policy on your source repository.

8. **Save Changes**
   - After configuring your replication settings, click on **Save** or **Update** to apply the changes.

9. **Confirm Replication**
   - Once replication is enabled, you can monitor it from the same Replication tab. It may take some time for existing images to be replicated to the selected regions.

10. **Push Required**
    - Each time a push is sent out a replication process should start aswell
## Summary

Enabling cross-region replication in ECR via the AWS Management Console involves:
- Navigating to your ECR repository.
- Accessing the replication settings.
- Choosing destination regions.
- Saving your configuration.

Ensure you have the appropriate permissions and IAM roles in place to allow for replication. After setting it up, you can monitor the status of the replication in the console.
