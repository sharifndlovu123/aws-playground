
## create buckets
```bash
aws s3 mb s3://versioning-testing-is-fun-12232 --region us-east-1
```

## create unversioned file
```bash
echo "Helloworld" > text.txt
aws s3 cp text.txt s3://versioning-testing-is-fun-12232
```

## list bucket contents (wont show versioning information)
```bash
aws s3 ls s3://versioning-testing-is-fun-12232
```

## view objects (wont show versioning information)
```bash
aws s3api list-objects --bucket versioning-testing-is-fun-12232
```

## get version info
```bash
aws s3api list-object-versions --bucket versioning-testing-is-fun-12232 --prefix text.txt
```
MAKE NOT THAT THE VERSION ID IS NULL




## enable versioning 
```bash
aws s3api put-bucket-versioning --bucket versioning-testing-is-fun-12232 --versioning-configuration Status=Enabled

aws s3api get-bucket-versioning --bucket versioning-testing-is-fun-12232 
```



## get version info
```bash
aws s3api list-object-versions --bucket versioning-testing-is-fun-12232 --prefix text.txt
```
MAKE NOT THAT THE VERSION ID IS STILL NULL


## make new version of exisiting item
```bash
echo "Helloworld2" > text.txt
aws s3 cp text.txt s3://versioning-testing-is-fun-12232
```

## get version info
```bash
aws s3api list-object-versions --bucket versioning-testing-is-fun-12232 --prefix text.txt
```
MAKE NOT THAT THE VERSION ID IS NO LONGER NULL

## get latest content
```bash
aws s3 cp s3://versioning-testing-is-fun-12232/text.txt - | cat
```

## get specific version content
```bash
aws s3api get-object --bucket versioning-testing-is-fun-12232 --key text.txt /dev/stdout | cat
aws s3api get-object --bucket versioning-testing-is-fun-12232 --version-id '' --key text.txt /dev/stdout | cat
```


## delete objects, the versions still exist but the object is deleted, we can see the versions but we can't access it
```bash
aws s3api delete-object --bucket versioning-testing-is-fun-12232 --text.txt
```

## get version info
```bash
aws s3api list-object-versions --bucket versioning-testing-is-fun-12232 --prefix text.txt
```

## try fetch the specifically deleted object version -- it will show up
```bash
aws s3api get-object --bucket versioning-testing-is-fun-12232 --version-id '' --key text.txt /dev/stdout | cat
```


## bring back lost version by downloading it and bringing it back
```sh
aws s3api get-object --bucket versioning-testing-is-fun-12232 --version-id '' --key text.txt text.txt

aws s3api put-object --bucket versioning-testing-is-fun-12232 f--key text.txt
```

## get version info
```bash
aws s3api list-object-versions --bucket versioning-testing-is-fun-12232 --prefix text.txt
```


https://repost.aws/knowledge-center/s3-bucket-mfa-delete
SETTING UP MFA
- Step 1 go to iam users, under credentials, add a MFA device.
- Step 2 scan QR code and setup mfa code on chosn authenticator app.
- Step 3 setup put versionbucket, 
```
aws s3api put-bucket-versioning --bucket mybucketname --versioning-configuration MFADelete=Enabled,Status=Enabled --mfa "arn:aws:iam::1XXXXXXX6789:mfa/root-account-mfa-device 123789"
```
- Step 4 try delete a object specific version. it still wont let you if your the root, the mfa key will always be required
    aws s3api delete-object --bucket versioning-testing-is-fun-12232 --text.txt --vesion-id '' --mfa 'arn and code'
    the version will be completely gone we wll not see it. under list versions

- Step 5 list objec tversions
    aws s3api list-object-versions --bucket versioning-testing-is-fun-12232 --prefix text.txt

- Step 6 TEst the following
    Suspend versioning, only accessible via cli
    Suspending the versioning wont delete the objects versions inside, you can list them.
    Push a new or updated object onto a suspended versioning. 
    The new item will change versionID to null. and it stacks on the null version ID.

- Step 7 Clean UP
    Delete Bucket
    Delete the object,  