
## check engine 
aws rds describe-db-engine-versions --default-only --engine postgres



First 
## create secret manager for rds database
aws secretsmanager create-secret \
    --name MyRdsPassword \
    --secret-string "{\"password\":\"mypassword\"}"

## deploy cloudformation


# launch new ec2 instance
match sg to vpc one

connect to it if fails. 
conenct via ssh
ssh -i "connect-to-ec2-instance.pem" ec2-user@ec2-52-205-193-117.compute-1.amazonaws.com

## install post gres clinet
sudo dnf install postgresql15.x86_64 postgresql15-server -y

## connect with string url
psql postgresql://rootuser:mypassword@mydbinstance.c38u0ao2unhs.us-east-1.rds.amazonaws.com:5432/MyDatabase

## if the db hangs, add sg to the ec2 sg

add to database

CREATE TABLE tasks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

add insert also

INSERT INTO tasks (title, description, due_date, status)
VALUES
    ('Complete project proposal', 'Draft and finalize the Q4 project proposal', '2024-10-15', 'In Progress'),
    ('Review code changes', 'Perform code review for the new feature branch', '2024-09-20', 'Pending'),
    ('Update documentation', 'Revise user manual for v2.0 release', '2024-11-01', 'Not Started'),
    ('Fix login bug', 'Address issue with user authentication on mobile app', '2024-09-18', 'In Progress'),
    ('Prepare presentation', 'Create slides for the upcoming client meeting', '2024-10-05', 'Not Started');


## show me info
SELECT * FROM tasks LIMIT 5;


then terminate

and check database