## create kendra bucket s3
aws s3 mb s3://kendra-testing-bucket-12345 --region us-east-1

## create kendra policy
## go to roles now
<!-- create custom role to hold policy -->

aws kendra create-index \
    --name "my-index" \
    --description "my-kendra index" \
    --region us-east-1 \
    --tags Key=test-resources,Value=kendra Key=test-resources,Value=aws \
    --role-arn "arn:aws:iam::123456789012:role/Kendra-Index-Role" \
    --edition "DEVELOPER_EDITION"


## Create data datsource 
aws kendra create-data-source \
    --name "mystandard-s3-datasource" \
    --description "Example data source 1 for example index 1 contains the first set of example documents" \
    --tags Key=test-resources,Value=kendra Key=test-resources,Value=aws \
    --role-arn "arn:aws:iam::123456789012:role/data-source-kendra-role" \
    --index-id e4ef0ab7-c45a-403d-a166-0abe159d11c4 \
    --type S3 \
    --language-code "en" \
    --configuration '{"S3Configuration": {"BucketName": "kendra-testing-bucket-12345"}}' \
    --region us-east-1


## add file to s3 to test
aws s3 cp aws_documentation.pdf s3://kendra-testing-bucket-12345

## or add multi files
cd content
aws s3 sync . s3://kendra-testing-bucket-12345 --region us-east-1


## sync our stuff
aws kendra start-data-source-sync-job \
--id 73eeb0b2-664f-4178-b2b0-0f262966f602 \
--index-id e4ef0ab7-c45a-403d-a166-0abe159d11c4 \
--region us-east-1


## start query
aws kendra query \
--index-id e4ef0ab7-c45a-403d-a166-0abe159d11c4 \
--query-text "How many aws service are there and what languages can be found under the SDK/toolkits" \
--region us-east-1


## result

{
    "QueryId": "ddf1fb20-d740-49cf-949b-84515ac50320",
    "ResultItems": [
        {
            "Id": "ddf1fb20-d740-49cf-949b-84515ac50320-30c9f8ea-b50e-4a69-a11b-dca41abb39e3", 
            "Type": "DOCUMENT",
            "Format": "TEXT",
            "AdditionalAttributes": [],
            "DocumentId": "s3://kendra-testing-bucket-12345/aws_documentation.pdf",
            "DocumentTitle": {
                "Text": "aws_documentation",
                "Highlights": [
                    {
                        "BeginOffset": 0,
                        "EndOffset": 3,
                        "TopAnswer": false,
                        "Type": "STANDARD"
                    }
                ]
            },
            "DocumentExcerpt": {
                "Text": "...the latest version of\nthe AWS CLI\n\n\nConfigure the AWS CLI\n\n\nSDKs & toolkits\n\n\nAWS CDK C++ Go Java JavaScript\n\n\nKotlin .NET PHP Python Rust\n\n\nAzure\nDevOps\n\n\nJetBrains PowerShell\nVisual\nStudio\n\n\nVisual\nStudio Code...",
                "Highlights": [
                    {
                        "BeginOffset": 29,
                        "EndOffset": 32,
                        "TopAnswer": false,
                        "Type": "STANDARD"
                    },
                    {
                        "BeginOffset": 53,
                        "EndOffset": 56,
                        "TopAnswer": false,
                        "Type": "STANDARD"
                    },
                    {
                        "BeginOffset": 63,
                        "EndOffset": 67,
                        "TopAnswer": false,
                        "Type": "STANDARD"
                    },
                    {
                        "BeginOffset": 70,
                        "EndOffset": 78,
                        "TopAnswer": false,
                        "Type": "STANDARD"
                    },
                    {
                        "BeginOffset": 81,
                        "EndOffset": 84,
                        "TopAnswer": false,
                        "Type": "STANDARD"
                    }
                ]
            },
            "DocumentURI": "https://s3.us-east-1.amazonaws.com/kendra-testing-bucket-12345/aws_documentation.pdf",
            "DocumentAttributes": [
                {
                    "Key": "_source_uri",
                    "Value": {
                        "StringValue": "https://s3.us-east-1.amazonaws.com/kendra-testing-bucket-12345/aws_documentation.pdf"
                    }
                },
                {
                    "Key": "_excerpt_page_number",
                    "Value": {
                        "LongValue": 1
                    }
                }
            ],
            "ScoreAttributes": {
                "ScoreConfidence": "MEDIUM"
            },
            "FeedbackToken": "AYADeF0Be26CZREh35udRUkqcLAAXwABABVhd3MtY3J5cHRvLXB1YmxpYy1rZXkAREF1VXZXSDErU05EV3FrS0o1Y2VGRDlkWXJrQ205aVVlMHhqbkk5eDA3UmtNd2k3WGhNakpRd2xtYlFEdGJVbTZKQT09AAEAB2F3cy1rbXMAS2Fybjphd3M6a21zOnVzLWVhc3QtMTo3OTQyODk5MjcwNzA6a2V5LzA4YjVkYTRmLWQyOWEtNDU3Mi04OTAwLTRkZjMzN2VjYzljYwC4AQIBAHjHtYTqclWDjf5WL-m_xsZq1b9mncgz9KNLQr3u2EEmpAGAqOJS8NWDzjSg3hvStdMvAAAAfjB8BgkqhkiG9w0BBwagbzBtAgEAMGgGCSqGSIb3DQEHATAeBglghkgBZQMEAS4wEQQMCOHl6DsnlvAvIsS5AgEQgDsehHHD_L7w30sBApY3vjJ7f2MvpZQn2d1qc7ageRpzQWEAI_Ax3I87qvdXmtz8Ksw1D8F6DEV6r08QYwIAAAAADAAAEAAAAAAAAAAAAAAAAAC9MRjKysVTO86A5vc1SrOY_____wAAAAEAAAAAAAAAAAAAAAEAAAF2-tt93pTYO3YqxglU4MqqNJMY5dIbCJVFAp3w89b3oXtkuBYMRajyvmIrqCPlueKsR-22_lYfxvAdPUxyi3GyktgDp8vK5TbxyPKmbk6lw0Zc4ikhm5NqMQ8sWBb6yjxspy3PmdSOp5ohyampns1lbiJA6JgjzqW-EMmw357y9JM0l8Ppxru13tjURXlf34uh0DparyAiHxV7wc-veQcHcTIV1B2HgmTWMvxxg2HkvNv3cV4MrBIHoNafQ8MttGxqvwGAJ7jKJVwplqihwBYokO22E0jIj11Cd2r9cnZph_qRrf0ipjrkiez8Uk24A6Plhse5JYh5vH_2xTHurrIKkOmxvW45T4j4IFFAYY8dONUF6s3eSwex7V5aCm5ohstRMTlF6BTno_aPSqqPfuULhS-gc3WEinkQ6Yod4PsWr-cPg-vaaaGj6rvoFCEPJHJTE-EFBiKhU7vfKMCkrzmSXszKA4nX1BMsKuucAeRm6gqCs78Mw6VJmNx6z_74ASjFA4iY1pdNAGcwZQIwUsfiPL5G2Z2hhW86K7OZ5K11ph84rajhc_WR2X9UXwRyfLkld6iK0QcPFoA9znL1AjEA4KuzzwKGL5eo8GSwfc5EF-uBQLSI0bQB-_6GpMDzHBI8T8hjHUfYekrjX70nnkIr.ddf1fb20-d740-49cf-949b-84515ac50320-30c9f8ea-b50e-4a69-a11b-dca41abb39e3"
        }
    ],
    "FacetResults": [],
    "TotalNumberOfResults": 1
}


## remove bucket
aws s3 rb s3://kendra-testing-bucket-12345 --force