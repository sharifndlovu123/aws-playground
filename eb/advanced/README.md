# EXPRESS JS PROGRAM

# 1. Install express from npm
npm init -y
npm install express

# 2. Run npm i (install deps)
npm i

# 3. Run npm start
# (This step is included at the end of the script)

# 4. Install npm pg (postgres for db)
npm install pg

# 5. Import pg 
# (This is done in the index.js file)

# 6. Install postgres cli (assumes you're on a Debian-based system, adjust if necessary)
sudo apt-get update
sudo apt-get install postgresql-client

# 7. Create initial db with createdb study-sync -h localhost -u postgres
createdb study-sync -h localhost -U postgres

# 8. Connect to postgres client
# (This is done in the index.js file)

# 9. Create table via client (sql)
# (This is done in the index.js file)

# Create index.js file
cat << EOF > index.js
const express = require('express');
const { Pool } = require('pg');

const app = express();
const port = 3000;

const pool = new Pool({
  connectionString: 'postgresql://postgres@localhost/study-sync'
});

app.use(express.json());

app.get('/', (req, res) => {
  res.send('Hello World!');
});

app.listen(port, () => {
  console.log(`Server running on port ${port}`);
});

// Create table
pool.query(`
  CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
  )
`, (err, res) => {
  if (err) {
    console.error('Error creating table', err);
  } else {
    console.log('Table created successfully');
  }
});
EOF

# 3. Run npm start
npm start

# 4. create schema 
psql study sync < sql/schema.sql -h -u postgres

# 5. import data
psql study sync < sql/seed.sql -h -u postgres

# 6. verify data
enter client again via psql postgresql://
```
SELECT * FROM TABLENAME
```



## setting up Elastic Beanstalk cli

1. clone git repo git 

    clone https://github.com/aws/aws-elastic-beanstalk-cli-setup.git

2. activate installer 

    ```sh
    python .\aws-elastic-beanstalk-cli-setup\scripts\ebcli_installer.py
    ```

3. once installed initialize with eb init (ensure .eb file is under app.)
  - region
  - create new application
  - enter name
  - choose a language or platform
  - choose platform
  - yes code commit
  - yes key pair
  enter for all


  this setup wont have code commit setup.
  if code commit is desired do the following
   
  eb codesource (create repo) makes current app the source
  - codecommit
  - repo name
  - ensure main branch made and commit already sent

  now check code commit repo

4. make config var for eb extensions (under app)
mkdir .ebextentions
touch .ebextentions/001_envar.config

5. setup 001_envar.config file
  - set
  eg:
  option_Settings:
    awselasticbeanstalk:application:environment:
      PORT: 8081
      NODE_ENV: production

6. ensure a Procile and eb file
  eg:
  - web: node index.js


  add .elasticbeanstalk folder
  add config.yml file
  add configurations to the file.


7. create the env kind
  cheapest would be single instance (no ELB)
  auto adds a loadbalancer
  eb create --single

  - set name
  - dns prefix (study-sync-prod)
  - fleet no

  we might get a rds error due to no db yet.

  * ensure you setup a instance profile
  {
    1. create a role for ec2 and add beanstalkweb tier policy to assume role name = aws-elasticbeanstalk-ec2-role.
    2. keep instance profile empty

    "git add ."
    "git commit -m 'message' "
    "git push"


    if all else fails

    1. creat instance profile via cli
    2. then get instance profile and attach a role to it (add role to instance  profile)
    3. use instance profile , not role for instance profilef
  }

  if creation fails, try to delete a exisiting one


  ENSURE WE RECIEVE a ELASTIC IP

  In order to get inside the instance easy add ssm to the existing role

# 7. Ensure you create a RDS, in the same vpc (cfn)
  - ensure security group is set (eb uses launch configurations)
  - create a sg, allow http port 80 anywhere ipv4 and ipv6 inbound
  {
    add a config  file to .ebextensions
    option_settings:
      aws:autoscaling:launchconfigration
        SecurityGroups:
          - sg-Name
  }

  - ensure sg for db is the same
  - if you want to access the db 
  {
    1. get cloudnine(instance) sg or any instance , and add that sg into rds sg postgressql
    2. add psql into the instance (download postgressql 15)
    3. get enpoint url and connect to rds instance
    4. once inside, import data into the db either with schema and seed 
  }
  - under envar.config add database_url: postgresql://postgres.(). ensure connection is workign by testing it on 

  # 8  even if no db has beenn setup but the ap is functioning, run eb deploy

  if db is not functioning, go inside via ssh or sessions manager  inside the instance.
  run the following
    - be in root
    - check for app files, var, app, current    

# 9. set deploypolicy to Immutable
  create 000_deploy.config
    
    option_settings: 
      aws:elasticbeanstalk:command:
        DeploymentPolicy: Immutable
        HealthCheckSuccessThreshold: Warning
        IgnoreHealthCheck: false
        Timeout: "1000"
    