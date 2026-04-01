CREATE VIEW LoanPerCustomers AS
	SELECT C.FirstName, C.LastName, SUM(L.Amount) AS Total
		FROM Customers C JOIN CustomersLoans CL ON C.CustomerID = CL.CustomerID
			JOIN Loans L ON CL.LoanID = L.LoanID
	GROUP BY C.LastName, C.FirstName;
	 
SELECT C.FirstName, C.LastName, SUM(L.Amount) AS Total
		FROM Customers C JOIN CustomersLoans CL ON C.CustomerID = CL.CustomerID
			JOIN Loans L ON CL.LoanID = L.LoanID
	GROUP BY C.LastName, C.FirstName
HAVING SUM(L.Amount) > 50000;

SELECT *
	FROM Customers WHERE LastName LIKE 'Κολι%';

SELECT * 
	FROM LoanPerCustomers
	WHERE Total > 20000

UPDATE LoanPerCustomers
	SET total = 0
	WHERE FirstName LIKE '%γγελος';