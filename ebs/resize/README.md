## take note, changing or resizing volumes might require burstable instances, so rather use t3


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


T3 follows nitro, T2 follows xen

## loginto ec2

## enter as sudo
```bash
sudo su - ec2-user
```

# Modify Volume
```sh
aws ec2 modify-volume --size 12 --volume-id vol-098b39dabf29eaa66
```

## check vol
```bash
lsblk
```

we should see that there is a provisioned size, which is the previous size but the full size isnt added, we have to fix that

# Extend Filesystem

```sh
sudo growpart /dev/nvme0n1 1
sudo xfs_growfs -d /
```

# test and check
```bash
lsblk
```

> growpart is used to expand the partition to the whole disk. xfs_growfs is used to resize and apply the changes.

https://docs.aws.amazon.com/ebs/latest/userguide/recognize-expanded-volume-linux.html
https://awscli.amazonaws.com/v2/documentation/api/latest/reference/ec2/modify-volume.html#examples