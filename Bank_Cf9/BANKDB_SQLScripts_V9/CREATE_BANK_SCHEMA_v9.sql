CREATE TABLE Customers(
     CustomerID INT   NOT NULL,
     FirstName NVARCHAR(30) NULL,
     LastName NVARCHAR(30) NOT NULL,
     City NVARCHAR(30) NOT NULL, 
     PRIMARY KEY (CustomerID)
);

CREATE TABLE Branches(
     BranchID INT  NOT NULL,
     BranchName NVARCHAR(30) NOT NULL,
     City NVARCHAR(30) NOT NULL,
     Assets NUMERIC(18, 0) NOT NULL,
     PRIMARY KEY (BranchID)
);

CREATE TABLE  Accounts (
    AccountID   INT  NOT NULL, 
    AccountNumber  NVARCHAR(10)  NOT NULL,
    BranchID   INT  NOT NULL,
    Balance NUMERIC(18, 0) NOT NULL,
    PRIMARY KEY (AccountID),
    CONSTRAINT FK_Accounts_BranchID FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

CREATE UNIQUE INDEX IX_Accounts_AccountNumber ON Accounts(AccountNumber);


CREATE TABLE CustomersAccounts(
      CustomerID INT NOT NULL,
      AccountID INT NOT NULL,
      PRIMARY KEY (CustomerID, AccountID),
      CONSTRAINT FK_CustomersAccounts_CustomerID  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID), 
      CONSTRAINT FK_CustomersAccounts_AccountID  FOREIGN KEY (AccountID) REFERENCES Accounts (AccountID)
);

CREATE TABLE Loans(
      LoanID INT NOT NULL,
      LoanNumber NVARCHAR(10) NOT NULL,
      BranchID INT NOT NULL,
      Amount NUMERIC(18, 0) NOT NULL,
      PRIMARY KEY (LoanID),
      CONSTRAINT FK_Loans_BranchID FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

CREATE UNIQUE INDEX IX_Loans_LoanNumber ON Loans(LoanNumber);

CREATE TABLE CustomersLoans (
      CustomerID  INT  NOT NULL,
      LoanID   INT NOT NULL,
      PRIMARY KEY (CustomerID,LoanID),
      CONSTRAINT FK_CustomersLoans_CustomerID FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
      CONSTRAINT FK_CustomersLoans_LoanID FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);

