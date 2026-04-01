CREATE TABLE Actors
(
    AId INT PRIMARY KEY,
    FirstName NVARCHAR(100),
    LastName NVARCHAR(100),
    Gender NCHAR(1)
);

CREATE TABLE Directors
(
    DId INT PRIMARY KEY,
    FirstName NVARCHAR(100),
    LastName NVARCHAR(100)
);

CREATE TABLE Movies
(
    MId INT PRIMARY KEY,
    Title NVARCHAR(200),
    Pyear INT,
    Mrank DECIMAL(2,1)
);

CREATE TABLE MoviesDirectors
(
    DId INT FOREIGN KEY REFERENCES Directors(Did),
    MId INT FOREIGN KEY REFERENCES Movies(Mid),
    PRIMARY KEY (Mid, Did)
);

CREATE TABLE Roles
(
    AId INT FOREIGN KEY REFERENCES Actors(Aid),
    MId INT FOREIGN KEY REFERENCES Movies(Mid),
    Role NVARCHAR(100),
    PRIMARY KEY (Mid, Aid)
);

CREATE TABLE MoviesGenres
(
    MId INT FOREIGN KEY REFERENCES Movies(Mid),
    Genre NVARCHAR(100)
);

CREATE TABLE Users
(
    UserId INT PRIMARY KEY,
    UName NVARCHAR(50),
    Gender NCHAR(1),
    Age INT
);

CREATE TABLE UsersMovies
(
    UserId INT FOREIGN KEY REFERENCES Users(UserId),
    Mid INT FOREIGN KEY REFERENCES Movies(Mid),
    Rating INT,
    PRIMARY KEY (MId, UserId)
);
