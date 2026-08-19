# Setting Up Amazon EKS via the AWS Management Console

This document provides step-by-step instructions to set up Amazon Elastic Kubernetes Service (EKS) using the AWS Management Console.

## Steps to Set Up EKS

1. **Log in to the AWS Management Console**
   - Go to the [AWS Management Console](https://aws.amazon.com/console/) and log in with your credentials.

2. **Navigate to EKS**
   - In the AWS Management Console, type **"EKS"** in the search bar and select **Elastic Kubernetes Service** from the services list.

3. **Create an EKS Cluster**
   - Click on **Create cluster**.

4. **Cluster Configuration**
   - **Cluster Name**: Enter a name for your cluster.
   - **Kubernetes Version**: Choose the desired Kubernetes version.
   - **Cluster Service Role**: 
     - If you don’t have an IAM role for EKS, click on **Create a new role**. Follow the prompts to create a role with the necessary permissions.
   - **Networking**: 
     - Select your **VPC** (or create a new one if necessary).
     - Choose your **subnets** and **security groups**.

5. **Configure Cluster Logging** (Optional)
   - If you want to enable logging, select the log types you wish to enable (e.g., API, audit, authenticator).

6. **Review and Create**
   - Review your settings. Once satisfied, click **Create**.

7. **Wait for the Cluster to be Created**
   - It may take several minutes for the cluster to be created. You can refresh the page to check the status.

8. **Configure kubectl**
    https://hayao-k.dev/setting-up-a-working-environment-for-amazon-eks-with-aws-cloudshell

   - After your cluster is created, you’ll need to configure your `kubectl` command-line tool.
   - Go back to the EKS console, click on your cluster, and find the **Cluster Details** section.
   - Note the **Cluster ARN** and follow the provided command to update your kubeconfig. For example:
     ```bash
     aws eks update-kubeconfig --region <region> --name <cluster-name>
     ```

9. **Create Node Group**
   - After your cluster is ready, create a node group by clicking on **Add node group**.
   - **Node Group Name**: Enter a name.
   - **Node IAM Role**: Create or select an IAM role for the nodes.
   - **AMI Type**: Choose the Amazon EKS optimized AMI or another option as per your requirement.
   - **Instance Types**: Select the instance types for your worker nodes.
   - **Number of Nodes**: Specify the desired number of nodes for your node group.
   - **Networking**: Select subnets for the nodes.

10. **Review and Create Node Group**
    - Review the settings and click **Create**.

11. **Monitor Node Group Creation**
    - The node group creation process can take several minutes. Refresh the page to monitor the status.

12. **Deploy Applications**
    - Once the nodes are running, you can start deploying applications using `kubectl`.

## Summary

Setting up an EKS cluster through the AWS Management Console involves creating the cluster, configuring networking and IAM roles, and creating a node group. After the setup is complete, you can use `kubectl` to manage your Kubernetes applications.

Feel free to reach out if you have any questions or need further assistance!


FULL ANDREW BROWN TUTORIAL:  