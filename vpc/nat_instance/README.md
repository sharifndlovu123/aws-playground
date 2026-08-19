# NAT Instance

A NAT instance is a regular EC2 instance configured to let private-subnet resources reach the internet, as a self-managed alternative to a NAT Gateway.

## How it works

- The NAT instance sits in a public subnet with an Elastic IP.
- It receives traffic from private instances, replaces the source IP with its own, and forwards the request to the internet.
- On the response, it translates the destination address back to the private instance and forwards the traffic.

**Characteristics**

- A regular EC2 instance configured to perform NAT — requires manual setup and maintenance.
- Can become a bottleneck if not sized for the workload, and is a single point of failure unless you build in high availability across multiple AZs.
- Needs source/destination check disabled, plus security group rules allowing traffic from the private subnet.
- You pay for the EC2 instance's running time and data transfer.

**When to use it over a NAT Gateway**

Mostly for smaller deployments, test environments, cases where you want more control over the NAT device, or where the instance doubles as a bastion host. AWS recommends a managed NAT Gateway for most production use cases — better scalability, availability, and no maintenance overhead.

## Hands-on setup

### Create the VPC

- 1 public subnet, 1 private subnet, single AZ
- CIDR `10.0.0.0/16`
- No VPC endpoints

### Launch instance 1 — the NAT instance

- `t3.micro`, same VPC, public subnet
- Auto-assign public IP
- Default security group
- IAM role with SSM access (Session Manager)
- Inbound rule allowing all traffic from anywhere (for testing)
- Attach an Elastic IP
- User data:

```bash
sudo yum -y install iptables
echo 'net.ipv4.ip_forward = 1' | sudo tee -a /etc/sysctl.conf
sudo systemctl -p
sudo iptables -t nat -A POSTROUTING -o en5 -s 0.0.0.0/0 -j MASQUERADE

# if that fails, try:
sudo systemctl -w net.ipv4.ip_forward=1
```

- Under **Actions → Networking → Change source/destination check**, set it to **stop**.

### Point the route table at the NAT instance

In the VPC console, edit the private subnet's route table and add a route to `0.0.0.0/0` targeting the NAT instance.

### Verify it's working

Connect to the NAT instance (e.g. via Session Manager) and check IP forwarding and NAT rules:

```bash
sysctl --all | grep ip_forward   # should read 1, not 0
sudo iptables -L -v -n -t nat    # should show the MASQUERADE rule
```

### Launch instance 2 — the private instance

- Amazon Linux 2, `t2.micro`, same VPC, private subnet, same security group
- IAM role with SSM access

Connect via Session Manager and confirm outbound internet access works through the NAT instance:

```bash
curl ifconfig.me
ping google.com
```

Remember to swap the NAT instance for a managed NAT Gateway before running this for real — it's more scalable and AWS-managed.
