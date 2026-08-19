
## Create new bucket
```
aws s3api create-bucket --bucket encryption-testing-1121321 --region us-east-1
```


## create file
```
echo "Helloworld" > hello.txt
aws s3 cp hello.txt s3://encryption-testing-112132
```


Create our ms key under api createkey (creats a CMK)
```
aws kms create-key
```


## put object with encryption SS3-KMS 
```
aws s3api put-object \
--bucket encryption-testing-112132 \
--key hello.txt \
--body hello.txt \
--server-side-encryption "aws:kms" \
--ssekms-key-id ""
```


# fetch item with key
```
aws s3 cp s3://encryption-testing-112132 to ./hello.txt
```


FAILED
## put object with encryption SSE-C (requires algorithm)
```
export ENCODED_KEY=$(openssl rand 32 | -base64 32)
echo $ENCODED_KEY

failed ..
export MD5_VAL=$(echo -n $ENCODED_KEY | base64 --decode | md5sum | awk '{print $1}' | base64)


fixed..
ech0 $MD5_VAL
<!-- Explanation

    We take the encoded item, and decode it with base 64, then code encode it with a new algorithm -md5sum and take it back to base 64

    Right before encoding to base 64, we acknowledge it by printing(grep)

 -->
```
```
aws s3api put-object \
--bucket encryption-testing-112132 \
--key hello.txt \
--body hello.txt \
--sse-customer-algorithm AES256 \
--sse-customer-key $ENCODED_KEY \
--sse-customer-key-md5 $MD5_VAL
```

use open ssl, generate with rand 32 then add | base 64




Fixed
## put object with encryption SSE-C (requires algorithm)
```
openssl rand -out ssec.key 32

aws s3 cp hello.txt s3://encryption-testing-112132/hello.txt \
-sse-c AES256 \
--sse-c-key fileb:/ssec.key
```
# fetch item with key
```
aws s3 cp s3://encryption-testing-112132/hello.txt \
-sse-c AES256 \
--sse-c-key fileb:/ssec.key
```
