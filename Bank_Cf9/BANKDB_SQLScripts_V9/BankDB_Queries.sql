--Q1
SELECT City, LastName, FirstName
 FROM Customers
  ORDER BY City ASC, LastName ASC, FirstName ASC;

--Q2
SELECT *
  FROM Customers;

SELECT City, LastName, FirstName
 FROM Customers
  WHERE LastName='Γεωργίου';

SELECT *
 FROM Customers
  WHERE City IN ('Αθήνα', 'Πάτρα');

SELECT DISTINCT City
 FROM Customers
  ORDER BY City;

SELECT *
 FROM Accounts
  WHERE Balance >= 20000 AND Balance <= 50000
   ORDER BY Balance;

SELECT *
 FROM Accounts
  WHERE Balance BETWEEN 20000 AND 50000
   ORDER BY Balance;

SELECT *
 FROM Accounts
  ORDER BY Balance;

SELECT *
 FROM Branches;

SELECT Branches.BranchID, BranchName, AccountNumber
 FROM Branches JOIN Accounts ON Branches.BranchID = Accounts.BranchID
  ORDER BY BranchName;

SELECT Branches.BranchID, BranchName, AccountNumber
 FROM Branches, Accounts
  WHERE Branches.BranchID = Accounts.BranchID
   ORDER BY BranchName;

SELECT 
Customers.CustomerID AS ΚΩΔΙΚΟΣ_ΠΕΛΑΤΗ,
FirstName AS ΟΝΟΜΑ, LastName AS ΕΠΙΘΕΤΟ, 
AccountNumber AS ΑΡΙΘΜΟΣ_ΛΟΓΑΡΙΑΣΜΟΥ, 
Balance AS ΥΠΟΛΟΙΠΟ
FROM Customers 
	JOIN CustomersAccounts 
		ON Customers.CustomerID = CustomersAccounts.CustomerID
	JOIN Accounts 
		ON CustomersAccounts.AccountID = Accounts.AccountID
ORDER BY LastName;

SELECT
AccountNumber, 
Balance,
Balance * 1.1 AS "ΝΕΟ ΥΠΟΛΟΙΠΟ"
	FROM Accounts;

SELECT 
C.CustomerID AS ΚΩΔΙΚΟΣ_ΠΕΛΑΤΗ,
FirstName AS ΟΝΟΜΑ,
LastName AS ΕΠΙΘΕΤΟ, 
AccountNumber AS ΑΡΙΘΜΟΣ_ΛΟΓΑΡΙΑΣΜΟΥ, 
Balance AS ΥΠΟΛΟΙΠΟ
FROM Customers AS C
	JOIN CustomersAccounts AS CA
		ON C.CustomerID = CA.CustomerID
	JOIN Accounts AS A
		ON CA.AccountID = A.AccountID
ORDER BY LastName;