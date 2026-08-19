## delete subnet group
aws memorydb delete-subnet-group \
    --subnet-group-name memoerydb-subnetgroup

## Create Subnet group
aws memorydb create-subnet-group \
--subnet-group-name memoerydb-subnetgroup \
--description "my subnet group" \
--subnet-ids subnet-01aa3c8ce8ebc6078 \
--query SubnetGroup.ARN \
--output text

<!-- canceled and created on console -->


## create user
aws memorydb create-user \
    --user-name andrewbrown \
    --access-string "on ~* &~ +@all" \
     --authentication-mode \
         Passwords="H@lloworld1527022",Type=password

# Create acl
aws memorydb create-acl \
    --acl-name "new-acl-1" \
    --user-names "andrewbrown"

# create cluster
```sh
aws memorydb create-cluster \
    --cluster-name my-new-cluster \
    --node-type db.t4g.small \
    --acl-name new-acl-1 \
    --subnet-group memoerydb-subnetgroup
```

default vpc wont work