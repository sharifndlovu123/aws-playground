# Identity Center Configuration Steps

## Enable IAM Identity Center
- **Enable IAM Identity Center** to manage your users and permissions effectively.

## User Creation
- You can create users within the **Identity Center**. Each user can log into one or multiple accounts.

### Create a Group
1. Create a group (e.g., **Admin**).
2. Add users to this group.

## One-Time Password Information
- Ensure that you keep the following information secure for the one-time password:
  - **Access Portal URL**
  - **Username**
  - **One-Time Password**

## Testing Login
1. Test the login process.
2. Set a new password.
3. Note that initially, you will not have access to any applications.

## Adding Applications
1. Navigate to the **Applications** section.
2. Click **Add Application** and select the **Catalog**.
3. Choose an application (e.g., **GitHub**, **GitLab**, **Datadog**).
   - Remember that some applications may require **Enterprise Accounts** (e.g., **GitHub**).

## Account Management
1. Go to the **Accounts** section.
2. You should see a **hierarchical order** under **Root**.
3. Choose the appropriate account.
4. Select **Assign Users and Groups**, then choose a user or group.
5. Set up predefined permissions and submit the changes.

## Final Login and Dashboard
1. Log back into the account.m
2. You should see updates reflected on your **Dashboard**.

## Directory Changes
- If needed, you can change the directory to another source.
1. Navigate to **Microsoft Entra ID**.
2. Use the gallery to search for **AWS Single Sign-On** and utilize the metadata.

By following these steps, you will effectively set up and manage your identity center.