-- Q1
SELECT LastName, FirstName
FROM Actors
WHERE LastName LIKE 'Κ%'
ORDER BY LastName;

-- Q2
SELECT Title, ProductionYear
FROM Movies
WHERE ProductionYear BETWEEN 1990 AND 2007
ORDER BY ProductionYear DESC;

-- Q3
SELECT Movies.Title, Directors.LastName, Directors.FirstName
FROM Movies JOIN Directors ON Movies.DirectorID = Directors.DirectorID
WHERE ProductionCountry = 'GRC'
ORDER BY Directors.LastName;

-- Q4
SELECT Title, ProductionYear
FROM Movies JOIN Directors ON Movies.DirectorID = Directors.DirectorID
WHERE Directors.LastName = 'Σακελλάριος';

-- Q5
SELECT Title, ProductionYear
FROM Movies JOIN MoviesActors ON Movies.MovieID = MoviesActors.MovieID
			JOIN Actors ON Actors.ActorID = MoviesActors.ActorID
WHERE Actors.LastName = 'Eastwood';

-- Q6
SELECT LastName, FirstName
FROM Actors JOIN MoviesActors ON Actors.ActorID = MoviesActors.ActorID
			JOIN Movies ON Movies.MovieID = MoviesActors.MovieID
WHERE Movies.Title = 'Amelie';

-- Q7
SELECT COUNT(DISTINCT Movies.MovieID)
FROM Movies JOIN Copies ON Movies.MovieID = Copies.MovieID
WHERE Copies.MediaType = 'DVD';

-- Q8
SELECT COUNT(*)
FROM Movies JOIN Copies ON Movies.MovieID = Copies.MovieID
WHERE Copies.MediaType = 'DVD';

-- Q9
SELECT MAX(Copies.Price)
FROM Copies
WHERE Copies.MediaType = 'DVD';

-- Q10
SELECT SUM(Copies.Price)
FROM Movies JOIN Copies ON Movies.MovieID = Copies.MovieID
WHERE Copies.MediaType = 'BLU RAY';

-- Q11
SELECT Directors.FirstName, Directors.LastName, COUNT(Movies.DirectorID) AS MoviesNumber
FROM Directors JOIN Movies ON Directors.DirectorID = Movies.DirectorID
GROUP BY Directors.FirstName, Directors.LastName;

-- Q12
SELECT COUNT(Movies.MovieID)
FROM Movies JOIN MoviesActors ON Movies.MovieID = MoviesActors.MovieID
			JOIN Actors ON Actors.ActorID = MoviesActors.ActorID
WHERE Actors.LastName = 'Παπαγιαννόπουλος';

-- Q13
SELECT DISTINCT Actors.LastName, Actors.FirstName
FROM Actors JOIN MoviesActors ON Actors.ActorID = MoviesActors.ActorID
			JOIN Movies ON Movies.MovieID = MoviesActors.MovieID
WHERE Movies.ProductionCountry != 'GRC';

-- Q14
SELECT Movies.Title
FROM Movies JOIN MoviesActors ON Movies.MovieID = MoviesActors.MovieID
			JOIN Actors ON Actors.ActorID = MoviesActors.ActorID
WHERE Actors.LastName IN ('Κούρκουλος', 'Καρέζη')
GROUP BY Movies.Title
HAVING COUNT(DISTINCT Actors.LastName) = 2;

-- Q15
SELECT Movies.Title
FROM Movies JOIN MoviesActors ON Movies.MovieID = MoviesActors.MovieID
			JOIN Actors ON Actors.ActorID = MoviesActors.ActorID
WHERE Actors.LastName = 'Καρέζη'

EXCEPT

SELECT Movies.Title
FROM Movies JOIN MoviesActors ON Movies.MovieID = MoviesActors.MovieID
			JOIN Actors ON Actors.ActorID = MoviesActors.ActorID
WHERE Actors.LastName = 'Κούρκουλος';

-- Q16
SELECT Movies.Title
FROM Movies JOIN MoviesCategories ON Movies.MovieID = MoviesCategories.MovieID
			JOIN Categories ON Categories.CategoryID = MoviesCategories.CategoryID
WHERE Categories.Category IN ('Κωμωδία', 'Αισθηματική')
GROUP BY Movies.Title
HAVING COUNT(DISTINCT Categories.Category) = 2;

-- Q17
SELECT Categories.Category, COUNT(Movies.MovieID)
FROM Movies JOIN MoviesCategories ON Movies.MovieID = MoviesCategories.MovieID
			JOIN Categories ON Categories.CategoryID = MoviesCategories.CategoryID
GROUP BY Categories.Category
HAVING COUNT(Movies.MovieID) >= 5;

-- Q18
SELECT Directors.FirstName, Directors.LastName, COUNT(Movies.DirectorID) AS MoviesNumber
FROM Directors LEFT JOIN Movies ON Directors.DirectorID = Movies.DirectorID
GROUP BY Directors.FirstName, Directors.LastName

-- Q19
DELETE FROM MoviesCategories
WHERE CategoryID IN (
  SELECT CategoryID
  FROM Categories
  WHERE Category = 'Βιογραφία'
  );

DELETE FROM Categories
  WHERE Category = 'Βιογραφία';

--Q20
UPDATE Copies
SET Price = 70
FROM Copies JOIN Movies ON Copies.MovieID = Movies.MovieID
WHERE Copies.MediaType = 'DVD' AND Movies.Title = 'Amelie';