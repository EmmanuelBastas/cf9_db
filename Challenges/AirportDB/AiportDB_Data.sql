CREATE TABLE Flights
(
    FlightID     NVARCHAR(4) PRIMARY KEY,
    FromCity     NVARCHAR(30) NOT NULL,
    ToCity       NVARCHAR(30) NOT NULL,
    Distance     INT NOT NULL CHECK (Distance > 0),
    DepDate      DATE NOT NULL,
    DepTime      TIME NOT NULL,
    ArrDate      DATE NOT NULL,
    ArrTime      TIME NOT NULL,
    Price        INT CHECK (Price > 0)
);

CREATE TABLE Aircrafts
(
    AircraftID INT PRIMARY KEY,
    Name       NVARCHAR(50),
    Crange     INT
);

CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    LastName   NVARCHAR(30) NOT NULL,
    FirstName  NVARCHAR(30) NOT NULL,
    Salary     INT CHECK (Salary > 0)
);

CREATE TABLE Certified
(
    EmployeeID  INT,
    AircraftID  INT,
    PRIMARY KEY (EmployeeID, AircraftID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (AircraftID) REFERENCES Aircrafts(AircraftID)
);


/* ======================
   INSERT INTO Flights
   ====================== */

INSERT INTO Flights (FlightID, FromCity, ToCity, Distance, DepDate, DepTime, ArrDate, ArrTime, Price)
VALUES
('A300','Αθήνα','Τορόντο',1000,'2018-05-01','09:00','2018-05-01','18:00',800),
('A301','Αθήνα','Νέα Υόρκη',1200,'2018-05-01','09:00','2018-05-01','17:00',1000),
('A302','Αθήνα','Λονδίνο',500,'2018-05-02','18:00','2018-05-02','21:00',500),
('A303','Αθήνα','Λονδίνο',600,'2018-05-02','19:00','2018-05-02','22:00',600),
('A400','Αθήνα','Μελβούρνη',3000,'2018-05-03','19:00','2018-05-04','05:00',2500),
('A401','Λονδίνο','Μελβούρνη',2500,'2018-05-03','09:00','2018-05-03','20:00',3000),
('A305','Λονδίνο','Αθήνα',500,'2018-05-03','10:00','2018-05-03','12:00',400),
('A306','Παρίσι','Αθήνα',700,'2018-05-04','11:00','2018-05-04','13:00',600),
('A307','Ρώμη','Νέα Υόρκη',1500,'2018-05-04','12:00','2018-05-04','23:00',1700),
('A308','Λονδίνο','Νέα Υόρκη',1700,'2018-05-05','13:00','2018-05-05','21:00',2000);


/* ======================
   INSERT INTO Aircrafts
   ====================== */

INSERT INTO Aircrafts (AircraftID, Name, Crange)
VALUES
(1,'Boeing 787',10000),
(2,'Boeing 777',8000),
(3,'Boeing B29',2000),
(4,'Boeing 747',3000),
(5,'Airbus A320',5000),
(6,'Airbus A380',2000),
(7,'Learjet 23',1000),
(8,'Douglas DC3',7000),
(9,'Super Jumbo',15000),
(10,'Ilyushin',1500);


/* ======================
   INSERT INTO Employees
   ====================== */

INSERT INTO Employees (EmployeeID, LastName, FirstName, Salary)
VALUES
(10,'Αβραμίδης','Μάριος',6000),
(14,'Αγγελίδου','Μαρία',5000),
(15,'Αγγελοπούλου','Ελένη',2000),
(11,'Αθανασιάδης','Αγγελος',7000),
(16,'Αλεξάνδρου','Αννα',6000),
(17,'Βαμβακά','Νέλη',2000),
(12,'Βλαχόπουλος','Ιωάννης',1500),
(13,'Βούλγαρης','Δημήτρης',3000),
(18,'Γαλάνη','Νάντια',1000),
(19,'Γεωργίου','Γεώργιος',2000);


/* ======================
   INSERT INTO Certified
   ====================== */

INSERT INTO Certified (EmployeeID, AircraftID)
VALUES
(10,1),(10,2),(10,3),(10,4),
(11,2),(11,3),
(12,1),(12,2),(12,5),(12,6),
(13,7),(13,8),(13,9),
(14,10),(14,1),(14,9),
(15,10),
(16,8),(16,9);