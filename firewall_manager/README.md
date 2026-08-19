# Setting Up AWS Firewall Manager

This guide provides the steps to configure AWS Firewall Manager for centralized security policy management across multiple AWS accounts.

## Prerequisites

- **AWS Organizations** with all features enabled.
- You must have **AWS Config** and **AWS Config Recorder** enabled in all regions and accounts.
- The required **IAM permissions** to manage AWS Firewall Manager.

---

## Steps to Set Up AWS Firewall Manager:

### 1. **Enable AWS Organizations**
   AWS Firewall Manager works at the organization level, so it requires AWS Organizations to be set up.

   1. Navigate to the **AWS Organizations Console**.
   2. Ensure that **All Features** are enabled.
   3. Designate a management account to manage Firewall Manager policies for the organization.

### 2. **Enable AWS Firewall Manager**
   
   1. Go to the **Firewall Manager Console**.
   2. Click **Get started** (or **Enable** if you are setting it up for the first time).
   3. Choose your **Administrator Account** (the AWS Organizations management account).
   4. Verify that **AWS Config** is enabled across all AWS accounts and regions in your organization.
   
### 3. **Set Up AWS WAF or AWS Shield Policies**
   
   Once AWS Firewall Manager is enabled, you can start creating and managing policies across accounts. Common policies include AWS WAF (Web Application Firewall) or AWS Shield Advanced policies.

   #### Example: Create a WAF Policy

   1. Go to the **AWS Firewall Manager Console**.
   2. Click on **Create Policy**.
   3. Select **WAF policy**.
   4. Choose whether to create a new WAF rule group or use an existing one.
   5. Choose the scope of the policy (e.g., region, accounts, resource types).
   6. Configure the policy to apply across specific resources like Application Load Balancers (ALB), API Gateway, or CloudFront.
   7. Review and create the policy.
   
   The WAF policy is now deployed across all specified AWS accounts and regions.

### 4. **Create a Security Group Policy**

   AWS Firewall Manager allows you to manage security groups at scale across multiple accounts and VPCs.

   1. Navigate to the **Firewall Manager Console**.
   2. Click on **Create Policy**.
   3. Select **Security group policy**.
   4. Configure the policy to manage specific security group rules (e.g., block or allow specific ports or IP ranges).
   5. Specify the policy scope (e.g., all accounts in the organization or specific accounts).
   6. Review and create the policy.

### 5. **Manage AWS Shield Advanced Policies** (Optional)

   If you are using AWS Shield Advanced for DDoS protection, you can manage Shield Advanced protections with Firewall Manager.

   1. Navigate to the **Firewall Manager Console**.
   2. Select **Create Policy**.
   3. Choose **Shield Advanced** as the policy type.
   4. Select the resources (e.g., Elastic IPs, ALBs, CloudFront distributions) that you want to protect.
   5. Review and apply the policy across your organization.

### 6. **Monitor Compliance**

   AWS Firewall Manager helps you ensure that security policies are applied consistently across your organization.

   1. Go to the **Firewall Manager Console**.
   2. Select the **Policies** tab to view all active policies.
   3. View the **Compliance** tab to see if any resources are non-compliant with the set policies.
   4. Take corrective actions for non-compliant resources by adjusting policies or manually configuring the affected resources.

### 7. **Create Notifications for Non-Compliance**

   AWS Firewall Manager can trigger notifications for non-compliance.

   1. Navigate to the **Settings** tab in the Firewall Manager Console.
   2. Configure **SNS Topics** to send compliance notifications.
   3. Choose the events you want to be notified about, such as policy violations or resource non-compliance.
   4. Save the settings.

---

## Example: Creating a Centralized WAF Policy

1. In the **Firewall Manager Console**, click **Create Policy**.
2. Select **WAF Policy**.
3. Choose to either create a new WAF rule or import existing ones.
4. Select the resources (e.g., ALBs or CloudFront) to protect with the WAF policy.
5. Set the policy scope to **All Accounts** in the AWS organization.
6. Review and click **Create Policy**.
7. Monitor policy compliance under the **Compliance** tab.

---

## Cleanup

To remove AWS Firewall Manager policies:

1. Go to the **Policies** tab in the Firewall Manager console.
2. Select the policy you wish to delete.
3. Click **Delete**.
4. Confirm the deletion.

To disable AWS Firewall Manager:

1. Navigate to the **Settings** tab.
2. Click **Disable AWS Firewall Manager**.
3. Confirm the action.

---

## References

- [AWS Firewall Manager Documentation](https://docs.aws.amazon.com/firewall-manager)
- [AWS WAF Documentation](https://docs.aws.amazon.com/waf)
- [AWS Shield Advanced Documentation](https://docs.aws.amazon.com/shield)

