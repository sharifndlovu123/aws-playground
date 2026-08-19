
2 instances sharing a single volume

multi attached volumes is limtied to io2 volumes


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
cd /newvol
touch hello.txt
```

# for the second ec2 just mount, no need to format
mount the vol
```bash
sudo mkdir /newvol
sudo mount /dev/sdh /newvol
lsblk
df -h
```