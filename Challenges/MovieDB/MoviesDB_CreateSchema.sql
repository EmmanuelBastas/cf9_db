CREATE TABLE Director (
    DirectorID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL
);

CREATE TABLE Movie (
    MovieID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    [Year] INT,
    CountryCode NVARCHAR(3),
    Duration INT,
    DirectorID INT NOT NULL,
    CONSTRAINT FK_Movie_Director FOREIGN KEY (DirectorID) REFERENCES Director(DirectorID)
);

CREATE TABLE Actor (
    ActorID INT IDENTITY(1,1) PRIMARY KEY,
    ActorName NVARCHAR(200) NOT NULL
);

CREATE TABLE Category (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) NOT NULL
);

CREATE TABLE MovieActor (
    MovieID INT NOT NULL,
    ActorID INT NOT NULL,
    CONSTRAINT PK_MovieActor PRIMARY KEY (MovieID, ActorID),
    CONSTRAINT FK_MovieActor_Movie FOREIGN KEY (MovieID) REFERENCES Movie(MovieID),
    CONSTRAINT FK_MovieActor_Actor FOREIGN KEY (ActorID) REFERENCES Actor(ActorID)
);

CREATE TABLE MovieCategory (
    MovieID INT NOT NULL,
    CategoryID INT NOT NULL,
    CONSTRAINT PK_MovieCategory PRIMARY KEY (MovieID, CategoryID),
    CONSTRAINT FK_MovieCategory_Movie FOREIGN KEY (MovieID) REFERENCES Movie(MovieID),
    CONSTRAINT FK_MovieCategory_Category FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE Copy (
    Barcode NVARCHAR(50) PRIMARY KEY,
    MovieID INT NOT NULL,
    MediumType NVARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_Copy_Movie FOREIGN KEY (MovieID) REFERENCES Movie(MovieID)
);
