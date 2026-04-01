-- Intersect
SELECT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID

INTERSECT

SELECT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersLoans
		ON Customers.CustomerID = CustomersLoans.CustomerID;

-- Nested Query
SELECT DISTINCT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID
WHERE Customers.CustomerID
	IN (
	SELECT 
		CustomerID 
	FROM CustomersLoans
	);

-- Join
	SELECT DISTINCT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID
	JOIN CustomersLoans
		ON Customers.CustomerID = CustomersLoans.CustomerID;

-- Union
SELECT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID

UNION

SELECT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersLoans
		ON Customers.CustomerID = CustomersLoans.CustomerID;

-- Except
SELECT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID

EXCEPT

SELECT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersLoans
		ON Customers.CustomerID = CustomersLoans.CustomerID;

-- Not In (same as except)
SELECT DISTINCT
	Customers.CustomerID,
	LastName,
	FirstName
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID
WHERE Customers.CustomerID
	NOT IN (
	SELECT 
		CustomerID 
	FROM CustomersLoans
	);