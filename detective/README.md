# Setting Up Amazon Detective

This guide provides the steps to configure Amazon Detective to monitor and investigate security issues within your AWS accounts.

## Prerequisites

- AWS account with administrative permissions.
- AWS Security Hub and GuardDuty should be enabled for integrated threat detection.

---

## Steps to Set Up Amazon Detective:

### 1. **Enable Amazon Detective**
   Amazon Detective requires integration with Amazon GuardDuty and AWS Security Hub to analyze your environment.

   1. Navigate to the **Amazon Detective Console**.
   2. Click **Enable Amazon Detective**.
   3. Select the AWS account(s) you want to monitor.
   4. Confirm that you have enabled **Amazon GuardDuty** and **AWS Security Hub** for security findings.
   5. Click **Enable**.
   
   Amazon Detective will now start ingesting data from GuardDuty and Security Hub to build a behavioral graph.

### 2. **Review and Configure Data Ingestion**
   Once Detective is enabled, it starts analyzing security-related log data.

   1. Go to the **Settings** section in the Detective console.
   2. Review the **Data Ingestion** from services like GuardDuty, CloudTrail, and VPC Flow Logs.
   3. Detective automatically ingests historical data for up to 30 days for insights into past security events.

### 3. **Set Up Member Accounts (Optional)**
   You can add other AWS accounts to monitor through Detective.

   1. Navigate to the **Accounts** tab.
   2. Click **Add Member Account**.
   3. Enter the AWS Account ID(s) of the accounts you want to include.
   4. Review the details and click **Add**.

   The member accounts will now be part of the central monitoring in Detective.

### 4. **Investigate Findings**
   Amazon Detective provides visual analysis and insights into potential security issues.

   1. Navigate to the **Findings** section, where Detective displays potential security incidents from GuardDuty and AWS Security Hub.
   2. Select a **Finding** to investigate. Detective will provide detailed information, such as:
      - Related AWS CloudTrail events.
      - VPC flow log activity.
      - Historical user or resource behavior.

   3. Use the **Behavior Graph** to visualize relationships between the entities (e.g., IP addresses, AWS users) involved in the incident.
   4. Drill down into the timeline of the behavior for deep analysis.

### 5. **Generate Graphs for Investigation**
   To help with investigation, Detective creates behavior graphs that include entities like users, roles, IP addresses, and EC2 instances.

   1. Go to the **Graphs** tab in Detective.
   2. Select an entity type (e.g., **IP address**, **EC2 instance**, **IAM user**) to visualize its relationships and behavior.
   3. Click on an entity to view its:
      - Interaction with AWS resources.
      - API calls, network traffic, and security findings.

   4. Use these visual graphs to spot suspicious activity, understand how the entities are related, and gather evidence for deeper investigation.

### 6. **Integration with Other AWS Services**
   Detective can be integrated with other AWS services for enhanced visibility:

   - **Amazon GuardDuty**: Provides ongoing security monitoring and sends findings directly to Detective for further analysis.
   - **AWS Security Hub**: Consolidates security alerts and security posture across AWS accounts. These alerts are also available for investigation in Detective.

---

## Example: Investigating a GuardDuty Finding

1. Open the Amazon Detective console and navigate to **Findings**.
2. Click on a suspicious finding imported from GuardDuty (e.g., Unauthorized Access or Suspicious API Calls).
3. Investigate the entities related to the finding, such as the **IAM User** or **IP Address**.
4. Use the **Behavior Graph** to explore historical activity related to the user or IP address over time.
5. Look for unusual patterns in the user's or IP address's access to AWS resources, such as API calls or network activity.

---

## Cleanup

To disable Amazon Detective:

1. Go to the **Settings** tab in the Amazon Detective console.
2. Click **Disable Amazon Detective**.
3. Review the list of member accounts (if any) and confirm.
4. Click **Disable** to stop Amazon Detective from ingesting and analyzing data.

---

## References

- [Amazon Detective Documentation](https://docs.aws.amazon.com/detective)
- [Amazon GuardDuty Documentation](https://docs.aws.amazon.com/guardduty)

