Here's a reworded version of the process to set up CodePipeline for automating CodeDeploy deployments with new pushes to a CodeCommit repository:

Step 1: Create CodeCommit Repository
1. Navigate to AWS CodeCommit
2. Create a new repository
3. Note the repository URL for future use

Step 2: Set Up CodePipeline
1. Go to AWS CodePipeline
2. Click "Create pipeline"
3. Provide a name for your pipeline
4. Choose "New service role" or select an existing one
5. Keep the default artifact store location

Step 3: Configure Source Stage
1. Select "CodeCommit" as the source provider
2. Choose the repository you created in Step 1
3. Select the master branch
4. Enable Amazon CloudWatch Events for change detection

Step 4: Skip Build Stage
1. When prompted to add a build stage, choose "Skip build stage"

Step 5: Configure Deploy Stage
1. Select "AWS CodeDeploy" as the deploy provider
2. Choose the CodeDeploy application you created previously
3. Select the appropriate deployment group

Step 6: Review and Create Pipeline
1. Review your pipeline configuration
2. Click "Create pipeline"

Step 7: Handle Encryption Errors (if applicable)
If you encounter encryption errors:
1. Go to IAM
2. Locate the CodePipeline service role
3. Add necessary KMS policies to allow encryption/decryption of artifacts

Step 8: Initial Pipeline Run
1. Wait for the initial pipeline run to complete
2. Monitor the pipeline stages in the CodePipeline console

Step 9: Test Automated Deployment
1. Make a change to your code in the CodeCommit repository
2. Commit and push the changes
3. Observe the pipeline automatically trigger and deploy your changes

Step 10: Monitor Deployment
1. Watch the pipeline progress through its stages
2. Check the CodeDeploy console for detailed deployment information
3. Verify the changes on your EC2 instance once the deployment is complete

