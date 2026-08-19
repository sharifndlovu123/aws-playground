Certainly. I'll explain how to set up S3 Object Lock and upload a simple file using the AWS CLI. Here's a step-by-step guide:

1. Create a new S3 bucket with Object Lock enabled:
   ```
   aws s3api create-bucket --bucket my-locked-bucket --object-lock-enabled-for-bucket
   ```

2. Enable versioning on the bucket (required for Object Lock):
   ```
   aws s3api put-bucket-versioning --bucket my-locked-bucket --versioning-configuration Status=Enabled
   ```

3. Configure default Object Lock settings for the bucket:
   ```
   aws s3api put-object-lock-configuration --bucket my-locked-bucket --object-lock-configuration '{"ObjectLockEnabled": "Enabled", "Rule": {"DefaultRetention": {"Mode": "COMPLIANCE", "Days": 30}}}'
   ```
   This sets a default 30-day retention period in Compliance mode.

4. Create a simple text file:
   ```
   echo "This is a test file" > testfile.txt
   ```

5. Upload the file to S3 with Object Lock settings:
   ```
   aws s3api put-object --bucket my-locked-bucket --key testfile.txt --body testfile.txt --object-lock-mode COMPLIANCE --object-lock-retain-until-date "2024-11-09T00:00:00Z"
   ```
   This command uploads the file with a Compliance mode lock until November 9, 2024.

6. Verify the object's lock settings:
   ```
   aws s3api get-object-retention --bucket my-locked-bucket --key testfile.txt
   ```

7. Apply a legal hold to the object (optional):
   ```
   aws s3api put-object-legal-hold --bucket my-locked-bucket --key testfile.txt --legal-hold Status=ON
   ```

8. Verify the legal hold status:
   ```
   aws s3api get-object-legal-hold --bucket my-locked-bucket --key testfile.txt
   ```

9. Attempt to delete the object (this should fail due to Object Lock):
   ```
   aws s3api delete-object --bucket my-locked-bucket --key testfile.txt
   ```

10. List objects in the bucket:
    ```
    aws s3api list-objects-v2 --bucket my-locked-bucket
    ```

Remember:
- Replace "my-locked-bucket" with your desired bucket name.
- Adjust the retention date in step 5 as needed.
- The root AWS account or IAM users with proper permissions can bypass Governance mode, but not Compliance mode.
- Legal holds can be removed by users with proper permissions, regardless of retention periods.

This CLI approach allows you to script and automate the process of creating locked buckets and uploading protected files. Would you like me to explain any of these commands in more detail?