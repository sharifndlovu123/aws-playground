CONNECT VIA SSH

## generate new credentials and state its for cli


## we need a ssh key first, 
```
ssh-keygen -t rsa -f myec2connect
```

dont commit this info

## link ssh to the instance, check the az of the instance
```
aws ec2-instance-connect send-ssh-public-key \
    --instance-id i-1234567890abcdef0 \
    --instance-os-user ec2-user \
    --availability-zone us-east-1b \
    --ssh-public-key file://path/myec2connect.pub
```


# run this to enusre your ssh key is not publically visble
chmod 400 myec2connect

## connect very fast (60s tiemframe)
```
 ssh -i myec2connect ec2-user@ec2-34-204-200-76.compute-1.amazonaws.com

or shorter version
 ssh -i myec2connect ec2-user@ipv4/6 address
```