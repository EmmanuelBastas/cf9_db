CREATE TABLE AuditAccounts
(AccountID INT,
 AccountNumber NVARCHAR(10),
 BranchID INT,
 UserName NVARCHAR(30),
 UTime DATETIME NULL,
 BalanceOld NUMERIC(18,2),
 BalanceNew NUMERIC(18,2)
 );

CREATE TRIGGER modify_balance
ON Accounts
AFTER UPDATE
AS
IF UPDATE(balance)
BEGIN
	DECLARE @BOld NUMERIC (18,2),
	@BNew NUMERIC(18,2),
	@AccID INT,
	@AccNo NVARCHAR(10),
	@BranchID INT

SELECT @BOld = Balance FROM deleted
SELECT @BNew = Balance FROM inserted
SELECT @AccID = AccountID FROM deleted
SELECT @AccNo = AccountNumber FROM deleted
SELECT @BranchID = BranchID FROM deleted

INSERT INTO AuditAccounts VALUES (@AccID, @AccNo, @BranchID, USER_NAME(), GETDATE(),@BOld, @BNew)
END