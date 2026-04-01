SELECT
*
FROM Customers
WHERE LastName LIKE 'Α%';

SELECT
*
FROM Customers
WHERE LastName LIKE '%ίδης';

SELECT
*
FROM Customers
WHERE LastName LIKE '%ά%';

SELECT
*
FROM Accounts
WHERE AccountNumber LIKE 'A__6';

SELECT
*
FROM Customers
WHERE LastName LIKE '[ΑΆ]%';

SELECT
*
FROM Customers
WHERE LastName LIKE '[^Α]%';

SELECT
*
FROM Customers
WHERE LastName LIKE '[Α-Ε]%';

SELECT
*
FROM Customers
WHERE LastName LIKE 'Βαμβακά';

SELECT
*
FROM Customers
WHERE LastName = 'Βαμβακά';		-- When is a single item the = is more preferable (is calculated faster)

SELECT DISTINCT
Customers.CustomerID,
LastName,
FirstName
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID
ORDER BY LastName; 

SELECT
Customers.CustomerID,
LastName,
FirstName,
AccountNumber,
Balance
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID
	JOIN Accounts
		ON CustomersAccounts.AccountID = Accounts.AccountID
ORDER BY LastName;