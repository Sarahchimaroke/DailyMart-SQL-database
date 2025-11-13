CREATE DATABASE IF NOT EXISTS walletdb
    DEFAULT CHARACTER SET = 'utf8mb4';

USE walletdb;

    CREATE table customer_tb
    (
        customer_id int PRIMARY key AUTO_INCREMENT,
        fullname VARCHAR(25),
        gender ENUM('male','female'),
        email VARCHAR(255) UNIQUE,
        contact VARCHAR(25) UNIQUE,
        dob DATE
    );

show tables;
DESCRIBE customer_tb;
RENAME table customer_tb to customer;
drop table customer; 

alter table customer_tb 
add address VARCHAR(25); 

alter table customer_tb 
add created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

select (UUID());
SELECT * from customer_tb;

insert into customer_tb (fullname,gender,email, contact,dob,country) value 
('Okoye Ruth','female','okoye@gmail.com','12345678','1981-10-10','Nigeria');

insert into customer_tb (fullname,gender,email, contact,dob,country)
values('Michell Zuby','female','Zuby@yahoo.com','1938589678','1990-11-12','the Gambia'),
('Kinya Danso','female','Kinya@yahoo.com','183857689678','1990-11-10','Ghana'),
('Promise Amarachi','female','Amarachi@yahoo.com','10857689678','1990-11-10','Nigeria');


select fullname,gender  from customer_tb;

create table customer_account (
    account_id VARCHAR(100) PRIMARY  key DEFAULT(UUID()),
    account_number VARCHAR(13) UNIQUE,
    account_type ENUM('savings','current'),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    customer_id int,
    Foreign Key (customer_id) REFERENCES customer_tb ( customer_id)
);

use walletdb;


insert into customer_account
(account_number, account_type,customer_id)values
('14564678789','savings',1);
SELECT * from customer_account;
DESCRIBE customer_account;


create table credit_tb
(
 credit_id VARCHAR(100) PRIMARY  key DEFAULT(UUID()),
 amount_credit DOUBLE,
 transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
account_id VARCHAR(100),
Foreign Key (account_id) REFERENCES customer_account(account_id)

);

create table debit_tb
(
 debit_id VARCHAR(100) PRIMARY  key DEFAULT(UUID()),
 amount_debit DOUBLE,
 transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP, 
account_id VARCHAR(100),
Foreign Key (account_id) REFERENCES customer_account(account_id)
);

SELECT * from customer_account;
DELETE from customer_account; 
TRUNCATE customer_account; 


SELECT * from customer_tb;
SELECT fullname as 'customer name' from customer_tb;

SELECT * from customer_tb where fullname = "Augustine Danso";
SELECT * from customer_tb where customer_id = 1;

 