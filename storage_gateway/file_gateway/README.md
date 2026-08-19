# Setting Up AWS Storage Gateway (File Gateway with EC2)

This guide provides the steps to configure AWS Storage Gateway (File Gateway) using an EC2 instance to create a hybrid cloud storage solution.

## Prerequisites

- AWS account with administrative permissions.
- S3 bucket to store your file data.
- EC2 instance to host the Storage Gateway.

---

## Steps to Set Up AWS Storage Gateway (File Gateway on EC2):

### 1. **Launch an EC2 Instance for File Gateway**

   1. Navigate to the **EC2 Console**.
   2. Click **Launch Instance**.
   3. Choose an **Amazon Linux 2 AMI** or another suitable AMI.
   4. Select the instance type (e.g., `m5.large`).
   5. Configure **Security Groups** to allow access to necessary ports (e.g., HTTP, HTTPS, SMB/NFS).
   6. Launch the instance and note the **Public IP address**.

### 2. **Install and Configure Storage Gateway on EC2**

   1. SSH into your EC2 instance:
      ```
      ssh -i <your-key.pem> ec2-user@<public-ip>
      ```
   2. Install **AWS Storage Gateway**:
      - Download the Storage Gateway virtual machine (VM) from the [AWS Storage Gateway website](https://aws.amazon.com/storagegateway/downloads/).
   3. Deploy the VM on the EC2 instance.

### 3. **Activate the Storage Gateway**

   1. Navigate to the **Storage Gateway Console**.
   2. Click **Get started** and select **File Gateway**.
   3. For the **Gateway host platform**, choose **Amazon EC2**.
   4. Enter the **Public IP address** of your EC2 instance.
   5. Follow the on-screen instructions to **Activate** the gateway.

### 4. **Configure the S3 Bucket and File Share**

   1. In the **Storage Gateway Console**, create a **File Share**:
      - Choose an existing S3 bucket or create a new one.
      - Specify whether to use **NFS** or **SMB** protocol.
   2. Configure **Access Permissions**:
      - Set up IAM roles and policies to grant Storage Gateway access to the S3 bucket.
   3. Configure **Cache Storage** on your EC2 instance to store frequently accessed files.

### 5. **Mount the File Share on Clients**

   1. **NFS Client**:
      - Mount the file share on a Linux client:
        ```
        sudo mount -t nfs <FileGateway-IP>:/<FileShareName> /mnt
        ```
   2. **SMB Client**:
      - Mount the file share on a Windows or macOS client by connecting to the network share using the SMB protocol.

### 6. **Monitor and Manage the Gateway**

   1. Use **Amazon CloudWatch** to monitor performance metrics.
   2. View logs and errors in **CloudWatch Logs**.
   3. Manage and view files directly in the S3 bucket or through the file share.

---

## Example: Mounting an NFS Share

1. SSH into the client machine.
2. Mount the file share:

    sudo su ec2-user
    On Linux:
    sudo mount -t nfs -o nolock,hard 172.31.23.143:/sgw-2024-09-18-q0tza [MountPath]
    
    On Microsoft Windows:
    mount -o nolock -o mtype=hard 172.31.23.143:/sgw-2024-09-18-q0tza [WindowsDriveLetter]:
    
    On macOS:
    sudo mount -t nfs -o vers=3,rsize=1048576,wsize=1048576,hard, nolock -v 172.31.23.143:/sgw-2024-09-18-q0tza [MountPath]

3. Access files stored in S3 through the mounted directory.

---

## Cleanup

To clean up AWS Storage Gateway resources:

1. **Delete File Shares**:
- Navigate to the **File Shares** section in the **Storage Gateway Console**.
- Select the file share and click **Delete**.

2. **Delete Storage Gateway**:
- Go to the **Gateways** section.
- Select the gateway and click **Delete**.

---

## References

- [AWS Storage Gateway Documentation](https://docs.aws.amazon.com/storagegateway)
- [Amazon S3 Documentation](https://docs.aws.amazon.com/s3)



SAMPLE RUNING
sh-5.2$ whoami
ssm-user
sh-5.2$ sudo su - ec2-user
[ec2-user@ip-172-31-30-183 ~]$ ls
[ec2-user@ip-172-31-30-183 ~]$ pwd
/home/ec2-user
[ec2-user@ip-172-31-30-183 ~]$ mkdir sgw
[ec2-user@ip-172-31-30-183 ~]$ ls
sgw
[ec2-user@ip-172-31-30-183 ~]$ ^M
-bash: $'\r': command not found
[ec2-user@ip-172-31-30-183 ~]$ sudo mount -t nfs -o nolock,hard 172.31.23.143:/sgw-2024-09-18-q0tza /home/ec2-user/sgw
[ec2-user@ip-172-31-30-183 ~]$ ls -la
total 12
drwx------. 4 ec2-user ec2-user  85 Sep 18 17:07 .
drwxr-xr-x. 4 root     root      38 Sep 18 17:04 ..
-rw-r--r--. 1 ec2-user ec2-user  18 Jan 28  2023 .bash_logout
-rw-r--r--. 1 ec2-user ec2-user 141 Jan 28  2023 .bash_profile
-rw-r--r--. 1 ec2-user ec2-user 492 Jan 28  2023 .bashrc
drwx------. 2 ec2-user ec2-user  29 Sep 18 17:04 .ssh
drwxrwxrwx. 1 nobody   nobody     0 Sep 18 17:01 sgw
[ec2-user@ip-172-31-30-183 ~]$ cd sgw
[ec2-user@ip-172-31-30-183 sgw]$ touch hello.txt
[ec2-user@ip-172-31-30-183 sgw]$ ls
hello.txt


check s3 data