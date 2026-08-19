Import-Module AWS.Tools.S3

$bucketName = Read-Host -Prompt "Enter the S3 Bucket Name"

function BucketExists {
    $bucket = Get-S3Bucket -BucketName $bucketName -ErrorAction SilentlyContinue
    return $null -ne $bucket
    # check null is not equal to bucket
}

if (-not (BucketExists)){
    Write-Host "Bucket does not exist, closing script..."
} else {
    Remove-S3Bucket -BucketName $bucketName -DeleteBucketContent
    Write-Host "Success, bucket deleted closing script..."
}

#  ./s3/powershell_scripts/remove-bucket.ps1 