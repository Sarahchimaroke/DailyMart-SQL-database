# DailyMart SQL database

#  WalletDB Project

This project contains the SQL script for creating and managing a simple digital wallet database system.  
It was built using **MySQL** and includes tables for customers, their accounts, and related credit and debit transactions.

---

##  Database: `walletdb`

###  1. customer_tb
Stores customer details.

| Column Name | Data Type | Description |
|--------------|------------|--------------|
| customer_id | INT (PK, AUTO_INCREMENT) | Unique ID for each customer |
| fullname | VARCHAR(25) | Customer's full name |
| gender | ENUM('male','female') | Gender |
| email | VARCHAR(255) | Unique email address |
| contact | VARCHAR(25) | Unique phone number |
| dob | DATE | Date of birth |
| address | VARCHAR(25) | Customer's address |
| created_at | TIMESTAMP | Record creation time |

---

###  2. customer_account
Stores account details linked to each customer.

| Column Name | Data Type | Description |
|--------------|------------|--------------|
| account_id | VARCHAR(100) (PK) | Unique account ID (UUID) |
| account_number | VARCHAR(13) | Customer’s account number |
| account_type | ENUM('savings','current') | Type of account |
| created_at | TIMESTAMP | Record creation time |
| customer_id | INT (FK) | Links to `customer_tb(customer_id)` |

---

###  3. credit_tb
Stores credit transaction records.

| Column Name | Data Type | Description |
|--------------|------------|--------------|
| credit_id | VARCHAR(100) (PK) | Unique credit ID (UUID) |
| amount_credit | DOUBLE | Amount credited |
| transaction_date | DATETIME | Date and time of credit |
| account_id | VARCHAR(100) (FK) | References `customer_account(account_id)` |

---

###  4. debit_tb
Stores debit transaction records.

| Column Name | Data Type | Description |
|--------------|------------|--------------|
| debit_id | VARCHAR(100) (PK) | Unique debit ID (UUID) |
| amount_debit | DOUBLE | Amount debited |
| transaction_date | DATETIME | Date and time of debit |
| account_id | VARCHAR(100) (FK) | References `customer_account(account_id)` |

---
##  ERD (Entity Relationship Diagram)

![WalletDB ERD](walletdb-erd.png)

##  Features

 Create and manage customers  
 Link customers to multiple accounts  
 Record credit and debit transactions  
 Use UUID for unique identification  
 Simple queries for SELECT, INSERT, and ALTER operations

---

##  How to Run

1. Open your MySQL terminal or workbench.
2. Run the script file `walletdb.sql` using:

   ```bash
   SOURCE path_to_your_file/walletdb.sql;
