#!/bin/bash

# Create the directory
mkdir -p my_folder

# Create a single CSV file with 20 rows
csv_file="manifest.csv"

# Add header to the CSV file (optional)
echo "bucket name, object key" > "$csv_file"

# Loop to add 20 rows to the CSV file
for i in {1..20}
do
  echo "batch-op-testing-12321321,file_$i" >> "$csv_file"
done

echo "CSV file with 20 rows created in the my_folder directory."