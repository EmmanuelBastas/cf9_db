-- Update statistics for a table 
UPDATE STATISTICS HumanResources.Employee;

-- Update statistics for all tables 
EXEC sp_updatestats;


-- A typical execution plan (Estimated and Actual Execution Plans)

SELECT Person.Person.BusinessEntityID, LoginID, JobTitle, FirstName, LastName  
FROM Person.Person JOIN HumanResources.Employee
    ON Person.Person.BusinessEntityID = HumanResources.Employee.BusinessEntityID;


-- CIS

SELECT * FROM Production.Product;

-- TS 

CREATE SCHEMA myschema; 

CREATE TABLE myschema.person
(fname VARCHAR(30),
 lname VARCHAR(30)
);

SELECT * FROM myschema.person;


-- CSFields.

SELECT * FROM Sales.Customer;


-- IS

SELECT * FROM Production.Product WHERE Production.Product.ProductID BETWEEN 300 AND 500; 


-- Filter 

SELECT * FROM Person.Person WHERE PersonType = 'EM';


SELECT FirstName, LastName FROM Person.Person WHERE PersonType = 'EM';


SELECT FirstName, LastName FROM Person.Person WHERE LastName = 'Smith';


SELECT * FROM Person.Person WHERE LastName = 'Smith';


SELECT FirstName, LastName FROM Person.Person WHERE FirstName = 'Adam';


-- How to compare 

--Batch1

CHECKPOINT;
DBCC DROPCLEANBUFFERS;

SET STATISTICS IO ON;

SELECT * FROM Person.Person WHERE PersonType = 'EM';
SELECT * FROM Person.Person WHERE LastName = 'Smith';

SET STATISTICS IO OFF;


--Batch 2

SET STATISTICS IO ON;
CHECKPOINT;
DBCC DROPCLEANBUFFERS;

SELECT FirstName, LastName FROM Person.Person WHERE LastName = 'Smith';

SELECT FirstName, LastName FROM Person.Person WHERE FirstName = 'Adam';

SET STATISTICS IO OFF;


-- SORT  

SELECT * FROM Person.Person ORDER BY PersonType ASC;

SELECT FirstName, LastName FROM Person.Person ORDER BY FirstName;

SELECT FirstName, LastName FROM Person.Person ORDER BY LastName, FirstName;


--JOIN (Sort Merge Join, Hash Join, Nested Loop Join)

SELECT LastName, FirstName, EmailAddress
FROM Person.Person JOIN Person.EmailAddress 
    ON Person.Person.BusinessEntityID = Person.EmailAddress.BusinessEntityID 
WHERE LastName = 'Smith';


SELECT LastName, FirstName, EmailAddress
FROM Person.Person JOIN Person.EmailAddress 
    ON Person.Person.BusinessEntityID = Person.EmailAddress.BusinessEntityID; 

DBCC DROPCLEANBUFFERS;
SET STATISTICS IO ON;

SELECT Person.Person.BusinessEntityID, LoginID, JobTitle, FirstName, LastName  
FROM Person.Person JOIN HumanResources.Employee
    ON Person.Person.BusinessEntityID = HumanResources.Employee.BusinessEntityID;

SET STATISTICS IO OFF;


--SP


SELECT AddressLine1, AddressLine2, City, StateProvinceID, PostalCode 
FROM Person.Address
WHERE StateProvinceID = 55;


SELECT AddressLine1, AddressLine2, City, StateProvinceID, PostalCode 
FROM Person.Address
WHERE StateProvinceID = 59;


SELECT AddressLine1, AddressLine2, City, StateProvinceID, PostalCode 
FROM Person.Address
WHERE StateProvinceID = 9;


-- case 1

DBCC DROPCLEANBUFFERS;
DROP PROCEDURE p1;
CREATE PROCEDURE p1
@sid INT 
AS 
BEGIN 
    SELECT AddressLine1, AddressLine2, City, StateProvinceID, PostalCode 
    FROM Person.Address
    WHERE StateProvinceID = @sid;
END;


EXECUTE p1 @sid = 9;
EXECUTE p1 @sid = 55;


-- case 2

DROP PROCEDURE p1;
CREATE PROCEDURE p1
@sid INT 
WITH RECOMPILE
AS 
BEGIN 
    SELECT AddressLine1, AddressLine2, City, StateProvinceID, PostalCode 
    FROM Person.Address
    WHERE StateProvinceID = @sid;
END;

EXECUTE p1 @sid = 9;
EXECUTE p1 @sid = 55;


--case 3

DROP PROCEDURE p1;
CREATE PROCEDURE p1
@sid INT 
AS 
BEGIN 
    SELECT AddressLine1, AddressLine2, City, StateProvinceID, PostalCode 
    FROM Person.Address
    WHERE StateProvinceID = @sid
    OPTION (OPTIMIZE FOR (@sid = 55));
END;

EXECUTE p1 @sid = 9;
EXECUTE p1 @sid = 55;


----- Same results different plans !!!!
--bank database

SELECT LastName, FirstName 
FROM Customers JOIN CustomersAccounts
    ON Customers.CustomerID = CustomersAccounts.CustomerID

INTERSECT   

SELECT LastName, FirstName 
FROM Customers JOIN CustomersLoans
    ON Customers.CustomerID = CustomersLoans.CustomerID


SELECT LastName, FirstName 
FROM Customers JOIN CustomersAccounts
    ON Customers.CustomerID = CustomersAccounts.CustomerID
WHERE Customers.CustomerID IN (SELECT CustomerID FROM CustomersLoans);


SELECT LastName, FirstName 
FROM Customers
WHERE EXISTS ( SELECT * FROM CustomersAccounts WHERE CustomersAccounts.CustomerID = Customers.CustomerID) AND
      EXISTS (SELECT *  FROM CustomersLoans WHERE CustomersLoans.CustomerID = Customers.CustomerID);
