## Create new bucket
```
aws s3 mb s3://prefixes-testing-withbucket-121212
```


## create the prefix folder
<!-- always have a forward slash at the end -->
```
aws s3api put-object --bucket=prefixes-testing-withbucket-121212 --key="hello/"
```


maxbytes are 1024.
## create many folders
```
aws s3api put-object --bucket=prefixes-testing-withbucket-121212 --key="hello/car/test/sample/trtt/one/two/three/ipsom/fourth/zzzffdd/"
```

## delet3e bucket

```
aws s3 rb s3://prefixes-testing-withbucket-121212 
```