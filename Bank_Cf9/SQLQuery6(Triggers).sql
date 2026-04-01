CREATE TRIGGER trigger_customers
ON Customers
AFTER INSERT
AS
	BEGIN
		PRINT 'You made one insertion'
	END

SELECT * FROM Customers

INSERT Customers VALUES (1200, 'AAA', 'BBB', 'Athens')