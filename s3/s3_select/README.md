# create bucket

aws s3 mb s3://select-fun-testing-134923

# create file with data in it
aws cp top_anime.csv s3://select-fun-testing-134923/top_anime.csv