FAILED TO SETUP FINAL DEPLOY DUE TO BUILD RETRY LATER
tutorial: https://youtu.be/TTcyhhH2FWE?t=116466


run to instal packages to test

npm install express --save
npm start

archive app

zip -r my-node-js-app.zip app - linux
Compress-Archive -Path .\app -DestinationPath .\my-node-js-app.zip - powershell

upload zip file with batch
aws s3 cp my-node-js-app.zip s3://code-pipeline-v1--bucket-167583754/my-node-js-app.zip


AFTER SOURCE and Build PASS
step 1
make sure the instances we have are tagged
Extra settings to add for deploy setup
if the applicationstop fails

step 2 
go onto the instance. create the destination source/app dir = www/var/express-js-app or check yaml file.

step 3
we will need to pull the source code for the app.
give our instance  full s3 access with ssm under one role
test with - aws s3 ls

step 4
go to aws pipeline bucket and go to build output, and select the most recent artifact

copy contents of the package.json
add src/app.js
add aws/subdirs

step 5
install the codedeploy agent for linux, either use ruby or pkg
go to ssm,check run command, search for awsConfigureAwsPackage
under name AWSCodeDeployAgent, select instance manually and run command
check if its installed and running
```
systemctl status code-deploy-agent
if not running start it
```
sudo codedeploy-agent start

step 6 
codedeploy might not find appsec.yaml file
ensure all those are added onto the ec2 instance.

download the entire codedeploy dir
and add files onto the instance.

add chmod u+x * 
makes all scripts executable

Hint user cfn to add suerdata to clone a repo to have the folder


step 7, 
still having issues check codedeploy-agent.log
found under var/log/aws/codedeploy-agent

step 8 ensure all scrips have correct dir, aws/codedeploy/scritps

if you get a, file already exists in dir add the following
under appspecfile
add
under files
file_exists_behaviour: OVERWRITE

step 9
once deployed
open port to 0.0.0.0 to all, to view the public ip
if it fails
try curl the localhost on the instance, to see if its running

if not scripts might not be running.

try run them