USE DWH



CREATE TABLE DimCustomer (
    customer_id INT NOT NULL,
    customer_name VARCHAR(25),
    addres VARCHAR(255),
    city_id INT,
    age INT,
    gender VARCHAR (255),
    email VARCHAR (255),
    CONSTRAINT PK_DimCustomer PRIMARY KEY (customer_id)

);
GO

CREATE TABLE DimBranch (
    branch_id INT NOT NULL,
    branch_name VARCHAR(255),
    branch_location VARCHAR (255),
    CONSTRAINT PK_DimBranch PRIMARY KEY (branch_id)
);

GO

CREATE TABLE DimAccount (
    account_id INT NOT NULL,
    customer_id INT,
    account_type VARCHAR (255),
    balance DECIMAL(18,2),
    date_opened DATE,
    status VARCHAR (255),
    CONSTRAINT PK_DimAccount PRIMARY KEY (account_id),
    CONSTRAINT FK_DimAccount_Customer
        FOREIGN KEY (customer_id) REFERENCES DimCustomer(customer_id)
);

GO

CREATE TABLE FactTransaction (
    transaction_id INT NOT NULL,
    account_id INT,
    branch_id INT,
    transaction_date DATE,
    amount DECIMAL (18,2),
    transaction_type VARCHAR (255),
    CONSTRAINT PK_FactTransaction PRIMARY KEY (transaction_id),
    CONSTRAINT FK_FactTransaction_Account 
        FOREIGN KEY (account_id) REFERENCES DimAccount (account_id),
    CONSTRAINT FK_FactTransaction_Branch
        FOREIGN KEY (branch_id) REFERENCES DimBranch (branch_id)
);

GO

select name from sys.tables
SELECT * FROM DimCustomer

EXEC sp_rename 'DimCustomer.city_name', 'city_id', 'COLUMN';
ALTER TABLE DimCustomer ALTER COLUMN city_id INT;

