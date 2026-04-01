CREATE TABLE Artist (
	ArtistID INT IDENTITY(1,1) PRIMARY KEY,
	FullName NVARCHAR(100) NOT NULL,
	Quality NVARCHAR(50) NOT NULL,
	Gender NVARCHAR(50) NOT NULL,
	BirthYear INT NOT NULL,
	Birthplace NVARCHAR(100) NOT NULL
);

CREATE TABLE Category (
	CategoryID INT IDENTITY(1,1) PRIMARY KEY,
	CategoryName NVARCHAR(50) NOT NULL
);

CREATE TABLE Material (
	MaterialID INT IDENTITY(1,1) PRIMARY KEY,
	MaterialName NVARCHAR(50) NOT NULL
);

CREATE TABLE Theme (
	ThemeID INT IDENTITY(1,1) PRIMARY KEY,
	ThemeName NVARCHAR(50) NOT NULL
);

CREATE TABLE Artwork (
	ArtworkID INT IDENTITY(1,1) PRIMARY KEY,
	Title NVARCHAR(100) NOT NULL,
	CreationYear INT NOT NULL,
	Height DECIMAL(5,2) NOT NULL,
	Width DECIMAL(5,2) NOT NULL,
	Depth DECIMAL(5,2) NOT NULL,
	Price DECIMAL(10,2) NOT NULL,
	ArtistID INT NOT NULL,
	CategoryID INT NOT NULL,
	CONSTRAINT FK_Artwork_Artist FOREIGN KEY (ArtistID) REFERENCES Artist(ArtistID),
	CONSTRAINT FK_Artwork_Category FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE Exhibition (
	ExhibitionID INT IDENTITY(1,1) PRIMARY KEY,
	ExhibitionTitle NVARCHAR(100) NOT NULL,
	StartDate DATE NOT NULL,
	EndDate DATE NOT NULL,
	ExhibitionLocation NVARCHAR(100) NOT NULL,
	ExhibitionType NVARCHAR(50) NOT NULL
);

CREATE TABLE Organizer (
	OrganizerID INT IDENTITY(1,1) PRIMARY KEY,
	OrganizerName NVARCHAR(100) NOT NULL,
	OrganizerLocation NVARCHAR(100) NOT NULL,
	CreationYear INT NOT NULL,
	WebPageAddress NVARCHAR(100) NOT NULL
);

CREATE TABLE Exhibition_Artwork (
	ExhibitionID INT NOT NULL,
    ArtworkID INT NOT NULL,
    CONSTRAINT PK_Exhibition_Artwork PRIMARY KEY (ExhibitionID, ArtworkID),
    CONSTRAINT FK_Exhibition_Artwork_Exhibition FOREIGN KEY (ExhibitionID) REFERENCES Exhibition(ExhibitionID),
    CONSTRAINT FK_Exhibition_Artwork_Artwork FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID)
);

CREATE TABLE Exhibition_Organizer (
	ExhibitionID INT NOT NULL,
    OrganizerID INT NOT NULL,
    CONSTRAINT PK_Exhibition_Organizer PRIMARY KEY (ExhibitionID, OrganizerID),
    CONSTRAINT FK_Exhibition_Organizer_Exhibition FOREIGN KEY (ExhibitionID) REFERENCES Exhibition(ExhibitionID),
    CONSTRAINT FK_Exhibition_Organizer_Organizer FOREIGN KEY (OrganizerID) REFERENCES Organizer(OrganizerID)
);

CREATE TABLE Artwork_Material (
	ArtworkID INT NOT NULL,
    MaterialID INT NOT NULL,
    CONSTRAINT PK_Artwork_Material PRIMARY KEY (ArtworkID, MaterialID),
    CONSTRAINT FK_Artwork_Material_Artwork FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    CONSTRAINT FK_Artwork_Material_Material FOREIGN KEY (MaterialID) REFERENCES Material(MaterialID)
);

CREATE TABLE Artwork_Theme (
	ArtworkID INT NOT NULL,
    ThemeID INT NOT NULL,
    CONSTRAINT PK_Artwork_Theme PRIMARY KEY (ArtworkID, ThemeID),
    CONSTRAINT FK_Artwork_Theme_Artwork FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    CONSTRAINT FK_Artwork_Theme_Theme FOREIGN KEY (ThemeID) REFERENCES Theme(ThemeID)
);