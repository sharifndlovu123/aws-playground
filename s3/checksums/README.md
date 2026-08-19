## create a new s3 bucket

```
aws s3 mb s3:://checksums-testing-bucket-1234512345
```
## create a file that we will do checksum on

```
echo "Hello mars" > message.txt
```

## get a checksum of a file for md5'

```
md5sum message.txt
```

## upload ourfile to s3

```
<!-- aws s3 cp new_object_key s3://checksums-testing-bucket-1234512345 -->

<!-- check a bucket with a object that contains a etag -->
aws s3api head-object --bucket checksums-testing-bucket-1234512345 --key myfile.
```

## upload file with a different kind of checksum
<!-- search aws s3 checksum -->
requires crc32 installed... or selected alogirthms BEST OPTION Rhash, which has most of them

```
hash text down
rhash --crc32 --simple myfile.txt (failed to work)
try ruby (zlib) hash
try ubdy for SHA-1 (digest)

<!-- crc32 -->
aws s3api put-object 
--bucket my-bucketname \
--key newfilenamecrc.txt \
--body myfile.txt \
--checksum-algorithm="CRC32" \
--checksum-crc32="rhash result"

<!-- SHA-1 -->
aws s3api put-object 
--bucket my-bucketname \
--key newfilenamesha1.txt \
--body myfile.txt \
--checksum-algorithm="SHA1" \
--checksum-sha1="sha-1 result"

```



## Last resort , upload file to s3 directly and check additional prperties and set the checksum to specific hash, and set the checksum value to none, aws will provide

step 1 - run echo item
then

step 2 - run md5sum and supply file
    md5sum message.txt

step 3 - upload ourfile to s3

step 4 -



VERY TRICKY RETURN LATER TO TRY OUT.