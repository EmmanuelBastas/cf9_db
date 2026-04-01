CREATE PROCEDURE Get_Customer_Info
@CustomerID INT
AS
BEGIN
	SELECT FirstName, LastName, City
	  FROM Customers
	WHERE CustomerID = @CustomerID
END;

EXEC Get_Customer_Info
@CustomerID = 1;

CREATE PROCEDURE Get_Customer_Name
@CustomerID INT,
@CustomerName NVARCHAR(100) OUT
AS
BEGIN
	SELECT @CustomerName = FirstName + ' ' + LastName
	  FROM Customers
	WHERE CustomerID = @CustomerID
END;

DECLARE @zzz NVARCHAR(100)
EXEC Get_Customer_Name
@CustomerID = 1,
@CustomerName = @zzz OUT;
PRINT @zzz;