### Creating a Route 53 Record

1. Go to the **Route 53** console.
2. Navigate to **Hosted Zones** and select the hosted zone for your domain (e.g., `testingexample.org`).
3. Click on **Create Record**.

4. Configure the record:
   - **Record Name**: Enter `www`.
   - **Record Type**: Choose `A - IPv4 address`.
   - **Value**: Add the public IP address of your EC2 instance.

5. Under **Routing Policy**, choose the desired policy (e.g., **Simple routing**).

6. Click **Create Record** to finalize.

Now, when you visit `www.testingexample.org`, the domain will point to your EC2 instance with that IP address.

> To ensure the IP address remains static, allocate an **Elastic IP** for your EC2 instance in the AWS console.


## Routing Policy Explanation

When you create a Route 53 record, you need to choose a **routing policy** based on your specific requirements:

- **Simple Routing**: All traffic is routed to a single resource (e.g., your EC2 instance). This is the most straightforward routing method if you only have one target for your domain.
- **Weighted Routing**: You can distribute traffic between multiple resources by assigning a weight value to each record. This is useful for load balancing between different servers or testing new deployments.
- **Latency Routing**: Route traffic to the resource with the lowest latency based on the user's location. Ideal for global applications where performance is critical.
- **Failover Routing**: Automatically redirects traffic to a backup resource if the primary one fails (e.g., switching to a secondary EC2 instance if the primary one goes down).
- **Geolocation Routing**: Routes traffic based on the geographic location of the user making the request, useful for region-specific content or services.

To choose the policy:
1. When creating a record, look for the **Routing Policy** section.
2. Select the routing policy that matches your use case.
3. Depending on the policy, you may be asked to input additional settings (e.g., weights for **Weighted Routing** or regions for **Geolocation Routing**).

### Creating an Elastic IP

Once you've set up the IP address routing for your domain, ensure your EC2 instance uses a **static IP address** by allocating an Elastic IP from the AWS console. This ensures that the IP address does not change if the instance is stopped or restarted.

1. Go to the **EC2 Dashboard**.
2. Under **Network & Security**, click **Elastic IPs**.
3. Click **Allocate Elastic IP** and associate it with your instance.

This will ensure your `www.testingexample.org` domain continues pointing to the correct EC2 instance.