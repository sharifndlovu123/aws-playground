Create a ebs volume in the back

gp3
20gb
3000iops
125 throughput
az same as server
encrypt

## enter as sudo
```bash
sudo su - ec2-user
```

## test 
Loginto ec2
run the command to see data 
```bash
df -h
or try
lsblk
```
lsblk means list block storage

# check file system
```bash
sudo file -s /dev/sdh
```


## make a file system first
```bash
mkfn -t xfs /dev/sdh
```

## the storage will need to be partitioned to set it up,
mount the vol
```bash
sudo mkdir /newvol
sudo mount /dev/sdh /newvol
lsblk
df -h
```

## add file to the volune, we might require permission
```bash
sudo chwon ec2-user:ec2-user /newvol
cd newvol/
touch goodbye.txt
ls
```