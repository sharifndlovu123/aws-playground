# Setting Up ACM for HTTPS on an EC2 Instance

ACM IS REQUIRED PER REGIONS
## 1. Create a Route 53 Domain
- Log in to the AWS Management Console and navigate to Route 53.
- Create a new hosted zone or select an existing one for your domain.
- ensure to add a wildcard to the domain *domain.org

## 2. Configure DNS Validation
- When creating the ACM certificate, choose the option for DNS validation. This will generate DNS records that need to be added to your Route 53 configuration.

## 3. Request a Certificate in ACM
- Navigate to the AWS Certificate Manager (ACM) service.
- Click on "Request a certificate" and enter your domain name.
- Follow the prompts to complete the request, ensuring that DNS validation is selected.

## 4. Add DNS Records in Route 53
- Once the certificate request is initiated, ACM will provide CNAME records for validation.
- Add these CNAME records to your Route 53 hosted zone to validate ownership of the domain.

## 5. Set Up an Application Load Balancer (ALB)
- Navigate to the EC2 Dashboard and select "Load Balancers."
- Create a new Application Load Balancer (ALB) if you don’t have one. Ensure that it is configured for the appropriate VPC and subnets.
- During the listener configuration, add a listener for port 443 (HTTPS).
  - Select "HTTPS" as the protocol.
  - Choose the ACM certificate that was previously created.

## 6. Configure the Target Group
- Use the same target group that your application instances are registered with.
- Ensure that no authentication is required for this listener.

## 7. Update Route 53 to Point to the Load Balancer
- In Route 53, create an A record (or Alias record) that points to the Application Load Balancer.
- Set the record type to "A" and select "Alias" to route traffic to the ALB.

## 8. Finalize the Setup
- Confirm that the ACM certificate status is “Issued” and the DNS records are correctly configured.
- Test access to your domain via HTTPS.

## 9. Cleanup (if necessary)
- If you need to remove the setup, delete the relevant stack and any associated resources in AWS.
- Remove the DNS records from Route 53 and delete the ACM certificate if it is no longer needed.
