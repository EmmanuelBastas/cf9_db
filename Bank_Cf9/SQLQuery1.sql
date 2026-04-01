CREATE TABLE Customers
(
 CustomerID INT NOT NULL,
 FirstName NVARCHAR(30) NULL,
 LastName NVARCHAR(30) NOT NULL,
 City NVARCHAR(30) NOT NULL,
 PRIMARY KEY (CustomerID)
);

CREATE TABLE Branches
(
 BranchID INT,
 BranchName NVARCHAR(30) NOT NULL,
 City NVARCHAR(30) NOT NULL,
 Assets NUMERIC(18,0) NOT NULL,
 PRIMARY KEY (BranchID)
);

CREATE TABLE Accounts
(
 AccountID INT,
 AccountNumber NVARCHAR(10) NOT NULL,
 BranchID INT NOT NULL,
 Balance NUMERIC(18,0) NOT NULL,
 PRIMARY KEY (AccountID),
 CONSTRAINT FK_Accounts_BranchID FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
 CONSTRAINT UC_Accounts_AccountNumber UNIQUE(AccountNumber),
 CONSTRAINT CK_Accounts_Balance CHECK (balance>=0)
);

CREATE UNIQUE INDEX IX_Accounts_AccountNumber ON Accounts(AccountNumber);

CREATE TABLE CustomersAccounts
(
 CustomerID INT,
 AccountID INT,
 PRIMARY KEY (CustomerID, AccountID),
 CONSTRAINT FK_CustomersAccounts_CustomerID FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
 CONSTRAINT FK_CustomersAcoounts_AccountID FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);