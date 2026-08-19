rust is very different seeing that it compiles to native codes, we use rust runtime client and then deploy with provided al2(amazon linux 2) runtime

https://docs.aws.amazon.com/lambda/latest/dg/lambda-rust.html
https://github.com/awslabs/aws-lambda-rust-runtime


# install scoop
```pwsh
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

# install cargo
```pwsh
scoop bucket add cargo-lambda https://github.com/cargo-lambda/scoop-cargo-lambda
scoop install cargo-lambda/cargo-lambda
```

## crreate new function
```pwsh
cargo lambda new example
http = yes
```

## build and deploy app
```pwsh
cd example
cargo lamba --build --release
```

## we should see a new release file

# we created a role called rustlambda role with has policy access to all lambda
## deploy lambda
```
cargo lambda deploy `
--iam-role arn:aws:iam::123456789012:role/RustLambdaAllRole
```