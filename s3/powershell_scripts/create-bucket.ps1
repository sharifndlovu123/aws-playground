#
Import-Module AWS.Tools.S3

$region = "us-east-1"

# Read hpst allows us to set a prompt
$bucketName = Read-Host -Prompt "Enter the S3 Bucket Name"

# write input to a specific var
Write-Host "AWS Region: $region"
Write-Host "S3 Bucket: $bucketName"


# check if bucket existsd already

function BucketExists {
    $bucket = Get-S3Bucket -BucketName $bucketName -ErrorAction SilentlyContinue
    return $null -ne $bucket
}

if (-not (BucketExists)){
    # create new file
    Write-Host "Bucket does not exist..."
    New-S3Bucket -BucketName $bucketName -Region $region
} else {
    Write-Host "Bucket already exists..."
}


# ./s3/powershell_scripts/create-bucket.ps1


#  write s3 object
$fileName = "myfile.txt"
$fileContent = "Hello World"
Set-Content -Path $fileName -Value $fileContent

Write-S3Object -BucketName $bucketName -File $fileName -Key $fileName
