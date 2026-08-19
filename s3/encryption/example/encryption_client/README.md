
## Create new bucket
```
aws s3api create-bucket --bucket encryption-testing-1121321 --region us-east-1
```


## create file
```
echo "Helloworld" > hello.txt
aws s3 cp hello.txt s3://encryption-testing-112132
```

# we will use ruby 
```
bundle init add dependencies then install them
bundle install

```

## create rb file and add code then run it
bundle exec ruby encrypt.rb

## clean up 
delete bucket
empty it