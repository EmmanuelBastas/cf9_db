--A. General Querries

--Q1
SELECT *
FROM Flights
WHERE ToCity = 'Τορόντο'
AND DepDate = '2018-05-01';

--Q2
SELECT *
FROM Flights
WHERE Distance BETWEEN 900 AND 1500
ORDER BY Distance ASC;

--Q3
SELECT ToCity, COUNT(*)
FROM Flights
WHERE DepDate BETWEEN '2018-05-01' AND '2018-05-30'
GROUP BY ToCity;

--Q4
SELECT ToCity, COUNT(*)
FROM Flights
GROUP BY ToCity
HAVING COUNT(*) >= 3;

--Q5
SELECT FirstName, LastName, COUNT(*)
FROM Certified
JOIN Employees
ON Certified.EmployeeID = Employees.EmployeeID
GROUP BY FirstName, LastName
HAVING COUNT(*) >= 3;

--Q6
SELECT SUM(Salary)
FROM Employees;

--Q7
SELECT SUM(Salary)
FROM Employees
WHERE EXISTS (
    SELECT *
    FROM Certified
    WHERE Employees.EmployeeID = Certified.EmployeeID);

--Q8
SELECT SUM(Salary)
FROM Employees
WHERE NOT EXISTS (
    SELECT *
    FROM Certified
    WHERE Employees.EmployeeID = Certified.EmployeeID);

--Q9
SELECT Name
FROM Aircrafts
WHERE Crange >= (
    SELECT Distance
    FROM Flights
    WHERE FromCity = 'Αθήνα'
    AND ToCity = 'Μελβούρνη'
);

--Q10
SELECT DISTINCT FirstName, LastName
FROM Employees
JOIN Certified
ON Employees.EmployeeID = Certified.EmployeeID
JOIN Aircrafts
ON Certified.AircraftID = Aircrafts.AircraftID
WHERE Aircrafts.Name LIKE 'Boeing%';

--Q11
SELECT E.LastName, E.FirstName
FROM Employees E
JOIN Certified C 
ON E.EmployeeID = C.EmployeeID
JOIN Aircrafts A 
ON C.AircraftID = A.AircraftID
WHERE A.Crange > 3000

EXCEPT

SELECT E.LastName, E.FirstName
FROM Employees E
JOIN Certified C 
ON E.EmployeeID = C.EmployeeID
JOIN Aircrafts A 
ON C.AircraftID = A.AircraftID
WHERE A.Name LIKE 'Boeing%';

--Q12
SELECT E.FirstName, E.LastName
FROM Employees E
WHERE E.Salary = (
    SELECT MAX(Salary)
    FROM Employees);

--Q13
SELECT E.FirstName, E.LastName
FROM Employees E
WHERE E.Salary = (
    SELECT MAX(Salary)
    FROM Employees
    WHERE Salary < (
        SELECT MAX(Salary)
        FROM Employees));

--Q14
SELECT A.Name
FROM Aircrafts A
JOIN Certified C 
ON A.AircraftID = C.AircraftID
JOIN Employees E 
ON C.EmployeeID = E.EmployeeID
GROUP BY A.AircraftID, A.Name
HAVING MIN(E.Salary) >= 6000;

--Q15
SELECT C.EmployeeID, MAX(A.Crange)
FROM Certified C
JOIN Aircrafts A
ON C.AircraftID = A.AircraftID
GROUP BY C.EmployeeID
HAVING COUNT(*) >= 3;

--Q16
SELECT E.FirstName, E.LastName
FROM Employees E
WHERE E.Salary < (
    SELECT MIN(F.Price)
    FROM Flights F
    WHERE F.ToCity = 'Μελβούρνη');

--Q17
SELECT LastName, FirstName, Salary
FROM Employees
WHERE EmployeeID NOT IN (
    SELECT DISTINCT Certified.EmployeeID
    FROM Certified)
AND Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE EmployeeID IN ( 
    SELECT DISTINCT EmployeeID FROM Certified));

--B. Views Querries

--Q18
CREATE VIEW Pilots AS
SELECT DISTINCT E.*
FROM Employees E
JOIN Certified C
ON E.EmployeeID = C.EmployeeID;

CREATE VIEW Other AS
SELECT DISTINCT E.*
FROM Employees E
WHERE NOT EXISTS (
    SELECT E.*
    FROM Certified C
    WHERE C.EmployeeID = E.EmployeeID);

SELECT SUM(Salary)
FROM Pilots;

SELECT SUM(Salary)
FROM Other;

SELECT FirstName, LastName, Salary
FROM Other
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Pilots);

--Q19
CREATE VIEW DirectFlights AS
SELECT A.Name, F.FlightID, F.FromCity, F.ToCity
FROM Aircrafts A
JOIN Flights F
ON A.Crange >= F.Distance;

SELECT Name, COUNT(FlightID)
FROM DirectFlights
GROUP BY Name;

--Q20 Stored Procedures
CREATE PROCEDURE PriceRating AS
BEGIN
    SELECT FlightID,
           CASE
               WHEN Price <= 500 THEN 'Φθηνή'
               WHEN Price <= 1500 THEN 'Κανονική'
               ELSE 'Ακριβή'
           END AS Category
    FROM Flights;
END;
GO