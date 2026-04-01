CREATE TABLE Actors
(   ActorID    INTEGER PRIMARY KEY,
    LastName   NVARCHAR(30) NOT NULL,
    FirstName  NVARCHAR(20)
);

CREATE TABLE Directors
(   DirectorID  INTEGER PRIMARY KEY,
    LastName    NVARCHAR(30) NOT NULL,
    FirstName   NVARCHAR(20)
);

CREATE TABLE Categories
(   CategoryID  INTEGER PRIMARY KEY,
    Category    NVARCHAR(50) NOT NULL
);

CREATE TABLE Movies
(   MovieID            INTEGER  PRIMARY KEY,
    Title              NVARCHAR(200) NOT NULL,
    ProductionYear     INTEGER,
    ProductionCountry  NVARCHAR(3),
    Duration           INTEGER,
    DirectorID         INTEGER,
    CONSTRAINT FK_Movies_DirectorID
        FOREIGN KEY (DirectorID) REFERENCES Directors(DirectorID)
);

CREATE TABLE Copies
(   CopyID     INTEGER  PRIMARY KEY,
    Barcode    INTEGER,
    MovieID    INTEGER,
    MediaType  NVARCHAR(10),
    Price      NUMERIC(5,2),

    CONSTRAINT FK_Copies_MovieID
        FOREIGN KEY (MovieID) REFERENCES Movies(MovieID),

    CONSTRAINT UQ_Copies_Barcode
        UNIQUE (Barcode)
);

CREATE TABLE MoviesActors
(   MovieID  INTEGER,
    ActorID  INTEGER,

    CONSTRAINT PK_MoviesActors
        PRIMARY KEY (MovieID, ActorID),

    CONSTRAINT FK_MoviesActors_MovieID
        FOREIGN KEY (MovieID) REFERENCES Movies(MovieID),

    CONSTRAINT FK_MoviesActors_ActorID
        FOREIGN KEY (ActorID) REFERENCES Actors(ActorID)
);

CREATE TABLE MoviesCategories
(
    MovieID    INTEGER,
    CategoryID INTEGER,

    CONSTRAINT PK_MoviesCategories
        PRIMARY KEY (MovieID, CategoryID),

    CONSTRAINT FK_MoviesCategories_MovieID
        FOREIGN KEY (MovieID) REFERENCES Movies(MovieID),

    CONSTRAINT FK_MoviesCategories_CategoryID
        FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
