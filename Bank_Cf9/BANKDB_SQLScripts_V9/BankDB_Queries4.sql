SELECT
	*
FROM Accounts

SELECT
	SUM (Balance) AS "ΣΥΝΟΛΟ ΚΑΤΑΘΕΣΕΩΝ"
FROM Accounts

SELECT
	AVG (Balance) AS "ΜΕΣΟΣ ΟΡΟΣ ΚΑΤΑΘΕΣΕΩΝ"
FROM Accounts

SELECT
	MAX (Balance)
FROM Accounts

SELECT
	MIN (Balance)
FROM Accounts

SELECT
	COUNT (Balance)
FROM Accounts

SELECT
	*
FROM Branches

SELECT
	City,
	SUM (Assets)
FROM Branches
GROUP BY City
HAVING SUM (Assets) > 70000  -- HAVING is set after the GROUP and the WHERE in the opposite is set before.

SELECT
	Customers.CustomerID,
	LastName,
	FirstName,
	SUM (Balance) AS "ΑΡΘΡΟΙΣΜΑ ΥΠΟΛΟΙΠΩΝ"
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID
	JOIN Accounts
		ON CustomersAccounts.AccountID = Accounts.AccountID
GROUP BY Customers.CustomerID, LastName, FirstName;

SELECT
	Customers.CustomerID,
	LastName,
	FirstName,
	COUNT (AccountNumber) AS "ΑΡΙΘΜΟΣ ΛΟΓΑΡΙΑΣΜΩΝ"
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID
	JOIN Accounts
		ON CustomersAccounts.AccountID = Accounts.AccountID
GROUP BY Customers.CustomerID, LastName, FirstName
HAVING COUNT (AccountNumber) >= 3;

SELECT
	Customers.CustomerID,
	LastName,
	FirstName,
	COUNT (CustomersAccounts.AccountID) AS "ΑΡΙΘΜΟΣ ΛΟΓΑΡΙΑΣΜΩΝ"
FROM Customers
	JOIN CustomersAccounts
		ON Customers.CustomerID = CustomersAccounts.CustomerID
GROUP BY Customers.CustomerID, LastName, FirstName
HAVING COUNT (CustomersAccounts.AccountID) >= 3;