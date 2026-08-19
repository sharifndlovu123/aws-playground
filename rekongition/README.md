## create bucket
aws s3 mb s3://testing-amazom-rekogniton-12345

## add image to s3
aws s3 cp mona_lisa.jpg s3://testing-amazom-rekogniton-12345

## run ruby
bundle exec ruby main.rb