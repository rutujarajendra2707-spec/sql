show databases;
create database BankingDB;
use BankingDB;

  create Table Customers (
  CustomwrsID int primary key,
  FirstName varchar(50),
  LastName varchar(50),
  Email varchar(100),
  Phone varchar(15),
  AccountCreationDate date
  );
  
  describe Customers;
  
  