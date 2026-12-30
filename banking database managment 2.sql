

CREATE DATABASE BankingDB;
USE BankingDB;

CREATE TABLE Customers (
    CustomerID INT,
    FirstName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches (
    AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);




ALTER TABLE Customers ADD DateOfBirth DATE;
ALTER TABLE Customers MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance CHECK (Balance >= 1000);

DROP TABLE AccountBranches;




ALTER TABLE Customers
ADD CONSTRAINT PK_Customers PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
MODIFY AccountID INT PRIMARY KEY;

ALTER TABLE Branches
MODIFY BranchID INT PRIMARY KEY;

ALTER TABLE Transactions
ADD CONSTRAINT PK_Transactions PRIMARY KEY (TransactionID);

ALTER TABLE Loans
ADD CONSTRAINT PK_Loans PRIMARY KEY (LoanID);




ALTER TABLE Accounts ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);

ALTER TABLE Accounts ADD BranchID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branches
FOREIGN KEY (BranchID) REFERENCES Branches(BranchID);

ALTER TABLE Transactions ADD AccountID INT;

ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Accounts
FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID);

ALTER TABLE Loans ADD CustomerID INT;

ALTER TABLE Loans
ADD CONSTRAINT FK_Loans_Customers
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);




ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);




SELECT * FROM Accounts;
SELECT * FROM Transactions;
SELECT * FROM Loans;

DESCRIBE Accounts;
DESCRIBE Loans;
DESCRIBE Customers;
DESCRIBE Branches;
DESCRIBE Transactions;



ALTER TABLE Loans
DROP FOREIGN KEY FK_Loans_Customers;

ALTER TABLE Loans
DROP COLUMN CustomerID;

ALTER TABLE Transactions
DROP FOREIGN KEY FK_Transactions_Accounts;

ALTER TABLE Transactions
DROP COLUMN AccountID;




select*from Customers;

describe Customers;

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','rahul@gmail.com','9876543210','1998-04-15',250000),
(102,'Ram','ram@gmail.com','9870207441','1997-02-16',15000),
(103,'Sita','sita@gmail.com','8907020607','1999-23-17',50000),
(104,'Arya','arya@gmail.com','9764373179','2007-12-12',75000),
(105,'Gauri','gauri@gmail.com','9823317979','2006-18-03',75000);

ALTER TABLE Customers
MODIFY CustomerID  primary key;

ALTER TABLE Customers
ADD CONSTRAINT Customers PRIMARY KEY (CustomerID);


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastNmae varchar(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    DateOfBirth DATE
);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth,)
VALUES
(101, 'Rahul','Sherma', 'rahul@gmail.com', '9876543210', '1998-04-15',250000),
(102, 'Ram', 'ram@gmail.com', '9870207441', '1997-02-16',15000),
(103, 'Sita', 'sita@gmail.com', '8907020607', '1999-03-17',50000),
(104, 'Arya', 'arya@gmail.com', '9764373179', '2007-12-12',75000),
(105, 'Gauri', 'gauri@gmail.com', '9823317979', '2006-03-18',75000);

select* from Customers;
DELETE FROM Customers;

INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(101, 'Rahul', 'rahul@gmail.com', '9876543210', '1998-04-15',250000);

INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(102,'Sita','sita@gmail.com','7020244979','1999-03-16',15000);

INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(103,'Arya','arya@gmail.com','9823317979','2007-05-12',50000);
INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(104,'Aryan','aryan@gmali.com','8329460069','2005-02-10',75000);
INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(105,'Usha','usha@gmail.com','9823317979','2006-07-27',75000);

SELECT * FROM Customers;
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202,102,'Savings',24000);
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(203,103,'Savings',26000);
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(204,104,'Savings',27000);
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(205,105,'Savings',28000);

select*from Accounts;

SET SQL_SAFE_UPDATES=0

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE Customers
SET Email='rahul@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

update accounts 
set balance=30000
where customerID=2001;

select * from accounts;

delete from transactions
where transactionTD=302;
select * from transactionns;

delete from accounts 
where accountID =202;

SELECT * FROM Customers;

SELECT FirstName, Email, Phone
FROM Customers;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

SELECT *
FROM Accounts
where Balance>25000;

SELECT *
FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,103);

SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';

select * from accounts;

select *from accounts
where balance<15000;

select* from transactions
where amount between 1000 and 10000;

select* from coustomers
where coustomerID in (104, 105);

SELECT *
FROM Customers
WHERE Email LIKE 's%';


SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

select* from Customers
order by Email ASC;

select * from Transactions;

select count(*) from Transactions;

INSERT INTO Transactions
(TransactionID, TransactionDate, Amount, TransactionType, AccountID)
VALUES
(101, '2026-12-01', 5000, 'Deposit', 201),
(102, '2026-12-02', 7000, 'Withdrawal', 202),
(103, '2026-12-03', 10000, 'Deposit', 203),
(104, '2026-12-04', 3000, 'Withdrawal', 204),
(105, '2026-12-05', 8000, 'Deposit', 205);

select AccountID from Accounts;

select *from Transactions;

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;


SELECT DISTINCT AccountType
FROM Accounts;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

select * from customers
order by Email ASC;

select * from Transactions
order by Amount DESC 
limit 5;

select distinct TransactionType 
from Transactions;

select * from Transactions 
limit 4 offset 3;

SELECT *
FROM Customers
WHERE Phone IS NULL;

SELECT *
FROM Customers
WHERE Email IS NOT NULL;

select * from customers
where Email is NULL;

select * from Accounts 
where Balance is not null;

SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

SELECT
    TransactionID,
    Amount,
    CASE
        WHEN Amount > 10000 THEN 'High Transaction'
        WHEN Amount >= 5000 THEN 'Medium Transaction'
        ELSE 'Low Transaction'
    END AS Transaction_Category
FROM Transactions;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

SELECT
    CustomerID,
    Balance,
    RANK() OVER (ORDER BY Balance DESC) AS Customer_Rank
FROM Accounts;

SELECT
    CustomerID,
    Balance,
    SUM(Balance) OVER (
        ORDER BY CustomerID
    ) AS Running_Total
FROM Accounts;

SELECT
    TransactionID,
    Amount,
    MAX(Amount) OVER () AS Maximum_Transaction
FROM Transactions;

SELECT *
FROM Customers
WHERE FirstName LIKE 'A%';

SELECT *
FROM Customers
WHERE Email LIKE '%gmail%';


SELECT *
FROM Customers
WHERE Email LIKE '%kar';

select * from customers
where FirstName like '%R';

select * from Customers 
where Email like '%yahoo%';

select *from Customers 
where Email like 'p%';


select *from Customers
where phone like '%99';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,105);

select * from Accounts 
where AccountType in ('Salary','Savings');

select * from  Transactions 
where TransactionType in ('Payment','Deposit');

select * from Customers
where CustomerID in (103,104);

select * from Accounts
where AccountID = 101;

SELECT *
FROM Customers
ORDER BY Email ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

select * from Customers
order by FirstName asc;

select * from Accounts
order by AccountType asc;

select* from Transactions
order by Amount desc;

select * from Customers
order by DateOfBirth asc;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;


SELECT *
FROM Transactions
ORDER BY Amount DESC
LIMIT 3;

SELECT *
FROM Customers
LIMIT 4;

SELECT *
FROM Accounts
LIMIT 3 OFFSET 2;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC
LIMIT 5;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

select * from customers;

SELECT
FirstName,
UPPER(FirstName) AS UpperCaseName
FROM customers;

SELECT
FirstName,
LOWER(FirstName) AS LowerCaseName
FROM customers;

SELECT
FirstName,
LENGTH(FirstName) AS NameLength
FROM customers;

SELECT
FirstName,
LEFT(FirstName,3) AS Initials
FROM customers;

SELECT
CONCAT(FirstName,' - ',Email) AS FullName
FROM customers;

SELECT ROUND(1256.75) AS Rounded_Value;

SELECT CEIL(1256.25) AS Ceiling_Value;

SELECT FLOOR(1256.75) AS Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

select * from customers;

SELECT CURDATE(); 

SELECT NOW();

SELECT
CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;


SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

Select
    LoanID,
    CustomerID, LoanAmount, RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS LoanRank
FROM Loans;




INSERT INTO Loans (LoanID, CustomerID, LoanAmount)
VALUES
(1, 101, 50000),
(2, 102, 75000),
(3, 103, 100000),
(4, 104, 25000),
(5, 105, 150000),
(6, 101, 80000),
(7, 102, 120000),
(8, 103, 60000),
(9, 104, 200000),
(10, 105, 90000);

select * from Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    DENSE_RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;

SELECT
    LoanID, CustomerID,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;

SELECT
    LoanID, CustomerID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;

select a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactionType, t.Amount
from Accounts a
inner join Transactions t
on a.AccountID = t.AccountID;

select a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactionType, t.Amount
from Accounts a
left join Transactions t
on a.AccountID = t.AccountID;


select a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactionType, t.Amount
from Accounts a
inner join Transactions t
on a.AccountID = t.AccountID
where t.TransactionType ='Deposit';

select a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactionType, t.Amount
from Accounts a
inner join Transactions t
on a.AccountID = t.AccountID
where a.Balance > 3000
order by a.Balance desc;

select* from Transactions
where Amount >
(
Select avg(Amount)
from Transactions
);

select AccountID, AccountType,Balance,CustomerID
from Accounts 
where Balance > (select avg(Balance) from Accounts )
order by Balance desc;

select AccountID,AccountType,Balance,CustomerID 
from Accounts 
where AccountID in ( select AccountID from Transactions where TransactionType='Deposit');

select AccountID,AccountType,Balance,CustomerID
from Accounts
where Balance = ( select max(Balance) from Accounts);

CREATE VIEW High_Balance_Accounts AS
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > 20000;

SELECT *
FROM High_Balance_Accounts;


select * from accounts;

 CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT
    a.AccountID, a.AccountType, a.Balance, a.CustomerID,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 20000;

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID,
    TransactionID,
    TransactionDate,
    TransactionType,
    Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;


























































































