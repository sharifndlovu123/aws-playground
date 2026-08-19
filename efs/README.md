Once you connect to the instance, connect to the efs via either option DNS or IP

before mounting we have to install efs, we also have to specifiy the dir

```bash
sudo su - ec2-user
sudo yum install -y amazon-efs-utils
sudo mkdir /mnt/efs
```

# Mounting selection

    ## Option A ip mounting

    ```bash
    sudo mount -t nfs4 -o nfsvers=4.1,rsize=1048576,wsize=1048576,hard,timeo=600,retrans=2,noresvport 172.31.20.45:/ /mnt/efs
    ```

    ## Option 2 dns mounting (choose one)

    ```bash
    sudo mount -t efs -o tls fs-06e0fb2ed793caecc:/ /mnt/efs)
    sudo mount -t nfs4 -o nfsvers=4.1,rsize=1048576,wsize=1048576,hard,timeo=600,retrans=2,noresvport fs-06e0fb2ed793caecc.efs.us-east-1.amazonaws.com:/ /mnt/efs
    ```


## add a file inside to test
```bash
sudo touch file.txt
```

## create another instance, inside the same vpc 
go into the file and mount the efs
install it 
and mount it again
view mnt/efs content
```bash
cd mnt/efs
ls 
```