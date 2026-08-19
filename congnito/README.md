   # Setting Up Amazon Cognito

This guide outlines the steps to configure Amazon Cognito for managing user authentication in your application.

## Prerequisites

- AWS account.
- IAM role with appropriate permissions to manage Cognito.

---

## Steps to Set Up Amazon Cognito:

### 1. **Create a User Pool**
   Amazon Cognito User Pools allow you to manage user sign-up, sign-in, and user attributes.

   1. Navigate to the **Amazon Cognito Console**.
   2. Click on **Manage User Pools**.
   3. Select **Create a user pool**.
   4. Provide a name for the user pool (e.g., `MyAppUserPool`).
   5. Configure **User Pool Settings**:
      - **Attributes**: Choose which attributes (e.g., email, phone number) users must provide during sign-up.
      - **Password Policy**: Define password strength rules.
      - **Multi-Factor Authentication (MFA)**: Enable if desired.

   6. Set up **User Sign-Up**:
      - Enable or disable self-registration.
      - Enable **Email** or **Phone Number** as an alias if required.

   7. **Configure Triggers** (optional):
      - Set up Lambda functions for pre-sign-up, post-confirmation, etc., if needed.

   8. **Review** and **Create the User Pool**.

### 2. **Create an App Client**
   The App Client allows your application to communicate with the user pool.

   1. Go to your newly created user pool.
   2. Under **App Clients**, select **Add an app client**.
   3. Provide a name for the app client (e.g., `MyAppClient`).
   4. Choose whether you want to generate a **Client Secret**.
   5. **Disable** (or enable) the following based on your needs:
      - **Generate Client Secret** (only needed if your app is server-side).
      - **Enable username and password authentication**.
      - **Enable user SRP (Secure Remote Password)**.
   6. Click **Create App Client**.

### 3. **Configure App Client Settings**

   1. In the **App Client Settings**, enable the authentication flow:
      - Enable **Cognito User Pool** as an identity provider.
      - Define a **Callback URL** (where users are redirected after sign-in, e.g., `http://localhost/callback`).
      - Set up **Logout URL**.
      - Enable the OAuth 2.0 flow(s) you need (e.g., **Authorization code grant**, **Implicit grant**).

### 4. **Enable Domain for Hosted UI** (Optional)
   Cognito provides a hosted UI for sign-in/sign-up forms.

   1. Go to **Domain name** under the **User Pool** settings.
   2. Enter a unique domain prefix (e.g., `myapp-login`).
   3. Click **Save**.
   4. The hosted UI will now be available at `https://yourdomainprefix.auth.region.amazoncognito.com`.

### 5. **Configure IAM Roles for Cognito Identity Pools**
   To enable identity management (optional, for federated access with Facebook, Google, etc.):

   1. In the Cognito console, click on **Federated Identities**.
   2. Select **Create Identity Pool**.
   3. Enter a name (e.g., `MyIdentityPool`).
   4. Enable **Unauthenticated Identities** if needed.
   5. Link the Identity Pool to the User Pool.
   6. **Create IAM roles** for authenticated and unauthenticated users.

---

## Example: Using Cognito with an Application

### 1. **Integrate with a Web Application (JavaScript SDK)**

   In your app, configure the Amazon Cognito JavaScript SDK:

   ```html
   <script src="https://sdk.amazonaws.com/js/aws-sdk-2.7.16.min.js"></script>
   <script>
     AWS.config.region = 'your-region'; // e.g., us-east-1
     var poolData = {
       UserPoolId: 'your-user-pool-id',  // e.g., us-east-1_XXXXXXXXX
       ClientId: 'your-client-id'        // Your App Client ID
     };
     var userPool = new AmazonCognitoIdentity.CognitoUserPool(poolData);
   </script>

var authenticationData = {
  Username: 'username',
  Password: 'password'
};
var authenticationDetails = new AmazonCognitoIdentity.AuthenticationDetails(authenticationData);

var userData = {
  Username: 'username',
  Pool: userPool
};
var cognitoUser = new AmazonCognitoIdentity.CognitoUser(userData);

cognitoUser.authenticateUser(authenticationDetails, {
  onSuccess: function (result) {
    console.log('access token + ' + result.getAccessToken().getJwtToken());
  },
  onFailure: function(err) {
    console.error(err);
  }
});
