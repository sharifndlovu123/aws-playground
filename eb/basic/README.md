## install ruby raisl with gem install rails

## run rails new example -A -J -T -d postgresql to build a project, we removed some of the items (rails new --help)

## add docker compose 

## run docker compose up
if an error persists
```sh
docker pull postgres:12-alpine
docker login
docker compose up
```

## add database to database.yml, found under config

## run bundle install

## start program
```sh
bundle exec rails s -b 0.0.0.0
```

if we get db connection error add the following to config/env/dev
this specifically approves the address
```
config.hosts
```

## create db
```
bundle exec rails db:create
```

## migrate db
```
bundle exec rails db:migrate
```

## generate a tables
```sh
cd example
rails generate migration create_tables
```