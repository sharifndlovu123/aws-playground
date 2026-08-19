# install requirements
```sh
pip freeze > requirements.txt
```

# test without container first
```sh
python app.py
```

## test with curl or open
simple : http://127.0.0.1:5000
normal: curl http://127.0.0.1:5000/api/hello/sharif
advanced method: curl http://127.0.0.1:5000/api/hello2?name=sharif 


## build with docker
docker build -t my-flask-app:latest 

## test it
docker run --name my-flask-app -p 5000:5000 my-flask-app


set tags to immutable to ensure image tags can't change, if wanted

## create a aws repo
set tags to immutable to ensure image tags can't change, if wanted
--image-tag-mutability

default will be set by default
```sh
aws ecr create-repository \
--repository-name simple-flask-app \
--region us-east-1

aws ecr create-repository `
--repository-name app `
--region us-east-1
```

## perform push to ecr
```sh
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin 123456789012.dkr.ecr.us-east-1.amazonaws.com

docker build -t simple-flask-app .

docker tag simple-flask-app:latest 123456789012.dkr.ecr.us-east-1.amazonaws.com/simple-flask-app:latest

docker push 123456789012.dkr.ecr.us-east-1.amazonaws.com/simple-flask-app:latest
````