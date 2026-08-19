#!/bin/bash

# Create the directory
DIR='files'
mkdir -p "$DIR"

# Loop to create 20 files
for i in {1..20}
do
  # Create a file with random content, size less than 100 bytes
  echo "This is file $i. Some random content." > "${DIR}/file_$i.txt"
done

echo "20 files created in the $DIR directory."