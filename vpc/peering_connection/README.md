Certainly! I'll guide you through setting up VPC peering with an instance in each VPC. This is a simpler alternative to Transit Gateway for connecting just two VPCs. Here's a step-by-step process:

1. **Create two VPCs**
   - Go to the VPC Dashboard in the AWS Console
   - Click "Create VPC"
   - For VPC 1:
     - Name: VPC-A
     - IPv4 CIDR block: 10.0.0.0/16
   - For VPC 2:
     - Name: VPC-B
     - IPv4 CIDR block: 172.31.0.0/16

2. **Create subnets in each VPC**
   - In the VPC Dashboard, go to "Subnets"
   - Click "Create subnet"
   - For VPC-A:
     - Name: Subnet-A
     - VPC: VPC-A
     - IPv4 CIDR block: 10.0.1.0/24
   - For VPC-B:
     - Name: Subnet-B
     - VPC: VPC-B
     - IPv4 CIDR block: 172.31.1.0/24

3. **Launch an EC2 instance in each VPC**
   - Go to the EC2 Dashboard
   - Click "Launch Instance"
   - Choose an Amazon Linux 2 AMI
   - Select t2.micro instance type
   - For the first instance:
     - Network: VPC-A
     - Subnet: Subnet-A
   - For the second instance:
     - Network: VPC-B
     - Subnet: Subnet-B
   - Configure security groups to allow ICMP (ping) traffic
   - Launch instances with a key pair

4. **Create VPC Peering Connection**
   - In the VPC Dashboard, go to "Peering Connections"
   - Click "Create Peering Connection"
   - Set a name (e.g., VPC-A-to-VPC-B)
   - Select VPC-A as the requester
   - Select VPC-B as the accepter
   - Click "Create Peering Connection"

5. **Accept the Peering Connection**
   - Select the peering connection you just created
   - Click "Actions" > "Accept Request"

6. **Update Route Tables**
   - Go to "Route Tables" in the VPC Dashboard
   - For VPC-A's route table:
     - Add a route:
       - Destination: 172.31.0.0/16 (VPC-B's CIDR)
       - Target: Select the peering connection
   - For VPC-B's route table:
     - Add a route:
       - Destination: 10.0.0.0/16 (VPC-A's CIDR)
       - Target: Select the peering connection

7. **Update Security Groups**
   - Ensure the security groups for both instances allow inbound ICMP traffic from the other VPC's CIDR

8. **Test the Connection**
   - Connect to one of the EC2 instances via SSH
   - Try to ping the private IP of the instance in the other VPC

Here's a quick way to test:

```bash
# From instance in VPC-A
ping <private-ip-of-instance-in-VPC-B>

# From instance in VPC-B
ping <private-ip-of-instance-in-VPC-A>
```

If the ping is successful, your VPC peering is working correctly.

Remember:
- VPC peering does not support transitive peering. If you peer A to B and B to C, A and C are not automatically connected.
- Ensure your VPC CIDR blocks don't overlap.
- VPC peering can work across regions and even across AWS accounts with proper setup.

This setup provides a direct connection between two VPCs, allowing resources in each VPC to communicate with each other as if they were in the same network.