# Creation dyanmo db is taking too long, check status with Descrieb Tabele

```sh
aws dynamodb describe-table --table-name StarShips --output table
```


## with the batch sending out, forces us to follow a json format and 25 max per batch
```sh
run ruby csv-to-json.rb
```

## add import command
```sh
aws dynamodb batch-write-item \
    --request-items file://request-items.json \
    --return-consumed-capacity INDEXES \
    --return-item-collection-metrics SIZE
```


## try get a simple item
```sh
aws dynamodb get-item \
--table-name Starships \
--key file://key.json
``



#### VERY IMPORTANT FOR SELF STUDY 
transact-get-items
transact-write-items