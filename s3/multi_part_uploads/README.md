## split exisiting file into num choice of files. 

```pwsh
split -l 5 quotes.txt split_file_
```

## create bucket.

aws s3 mb s3://simple-multi-upload-testing

## init and req upload id
```
aws s3api create-multipart-upload \
--bucket simple-multi-upload-testing \
--key 'quotes.txt'
```


{
    "ServerSideEncryption": "AES256",
    "Bucket": "simple-multi-upload-testing",
    "Key": "quotes.txt",
    "UploadId": "sZ7CgySySNVY8s9oysK.L9DNuVWjXfo4AEEiQk2pPcGqIXyWvl.qM3DqhhFtHYmTYqZ2WaeVoNVadv7bTHODCm.tEkNUJyNMe4lfFoaCPuEuHP5mbDD0D9.ZoZIKdIsy"    
}




## CHECK multi uploads
```
aws s3api list-multipart-uploads --bucket simple-multi-upload-testing --query Uploads[].UploadId
```


## upload and provide our upload id
```
export UPLOAD_ID='sZ7CgySySNVY8s9oysK.L9DNuVWjXfo4AEEiQk2pPcGqIXyWvl.qM3DqhhFtHYmTYqZ2WaeVoNVadv7bTHODCm.tEkNUJyNMe4lfFoaCPuEuHP5mbDD0D9.ZoZIKdIsy'

aws s3api upload-part --key 'quotes.txt' --bucket simple-multi-upload-testing --part-number 1 --body splitfileaa --upload-id $UPLOAD_ID

aws s3api upload-part --key 'quotes.txt' --bucket simple-multi-upload-testing --part-number 2 --body splitfileab --upload-id $UPLOAD_ID

aws s3api upload-part --key 'quotes.txt' --bucket simple-multi-upload-testing --part-number 3 --body splitfileac --upload-id $UPLOAD_ID

aws s3api upload-part --key 'quotes.txt' --bucket simple-multi-upload-testing --part-number 4 --body splitfilead --upload-id $UPLOAD_ID

aws s3api upload-part --key 'quotes.txt' --bucket simple-multi-upload-testing --part-number 5 --body splitfileae --upload-id $UPLOAD_ID

max is 1 -1000
```

## TELL THEM its done
aws s3api complete-multipart-upload \
--key 'quotes.txt' \
--bucket simple-multi-upload-testing \
--multipart-upload file://parts.json \
--upload-id $UPLOAD_ID


# clean up
aws s3 rm file
asw s3 rb s3://