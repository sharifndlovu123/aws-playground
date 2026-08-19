Usees Apache Casandra

## Create keyspace
CREATE KEYSPACE IF NOT EXISTS tutorialkeyspace
    WITH replication = {'class': 'SingleRegionStrategy'};

## create table
CREATE TABLE IF NOT EXISTS tutorialkeyspace.tutorialtable (
   name text,
   email text,
   age int,
   PRIMARY KEY (email)
);

## populate
INSERT INTO tutorialkeyspace.tutorialtable (name, email, age)
    VALUES ('John', 'john@example.com', 21);

## query
SELECT * FROM tutorialkeyspace.tutorialtable;