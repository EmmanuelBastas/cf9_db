CHECKPOINT
DBCC dropcleanbuffers

--Q1(a)(b)
--(a)PYear is used in the range filter, so it is placed in the key. Title is included to avoid lookups since it is only returned.
--(b)Same index is reused since the filtering column remains PYear and Title is already covered.
CREATE INDEX idx_movie_pyear1
ON Movies (Pyear) INCLUDE (Title);

--Q1(c)
--Both PYear and Title are placed in the key to support the ORDER BY clause without additional sorting.
CREATE INDEX idx_movie_pyear2
ON Movies (Pyear, Title);

--Q2(a)
--LastName is used for filtering, so it is placed in the key, while DId is included for the join.
--In MoviesDirectors, DId is used to access the rows, and MId is included for the next join.
SELECT Title, Pyear
FROM Movies M
JOIN MoviesDirectors MD
ON M.MId = MD.MId
JOIN Directors D
ON MD.DId = D.DId
WHERE D.LastName = 'Zygadlo';

CREATE INDEX idx_d_lastName
ON Directors (LastName) INCLUDE (DId);

CREATE INDEX idx_d_KeyOrder
ON MoviesDirectors (DId) INCLUDE (MId);

--Q2(b)
--MRank is used in filtering, so it is the key. Title and PYear are included to avoid lookups.
--Genre is used for filtering in MoviesGenres, while MId is needed for the join.
SELECT Title, Pyear, Mrank
FROM Movies M
JOIN MoviesGenres MG
ON M.MId = MG.MId
WHERE MG.Genre = 'Comedy' AND M.Mrank > 7;

CREATE INDEX idx_m_Mrank
ON Movies (Mrank) INCLUDE (Title, Pyear);

CREATE INDEX idx_mg_Genre
ON MoviesGenres (Genre) INCLUDE (MId);

--Q2(c)
--Both PYear and MRank are used in the filter, so they are placed in the key.
--Title is included to avoid extra lookups.
SELECT Title, MRank
FROM Movies
WHERE PYear = 2000 AND MRank > 5;

CREATE INDEX idx_movie_pyear_mrank
ON Movies (PYear, MRank) INCLUDE (Title);

--Q3.1
--MId is used to group roles per movie, while AId is needed for joining with actors.
--Gender is included to evaluate the condition without additional lookups.
SELECT M.Title
FROM Movies M
WHERE EXISTS (
    SELECT 1
    FROM Roles R
    WHERE R.MId = M.MId
)
AND NOT EXISTS (
    SELECT 1
    FROM Roles R
    JOIN Actors A
        ON R.AId = A.AId
    WHERE R.MId = M.MId
      AND A.Gender <> 'M'
);

CREATE INDEX idx_roles_mid
ON Roles (MId) INCLUDE (AId);

CREATE INDEX idx_actors_aid_gender
ON Actors (AId) INCLUDE (Gender);

--Q3.2
--Indexes support grouping by movie and joining with actors, while Gender is used in the aggregation condition.
SELECT M.Title
FROM Movies M
JOIN Roles R
ON M.MId = R.MId
JOIN Actors A
ON R.AId = A.AId
GROUP BY M.MId, M.Title
HAVING SUM(CASE WHEN A.Gender <> 'M' THEN 1 ELSE 0 END) = 0;

CREATE INDEX idx_roles_mid_aid
ON Roles (MId) INCLUDE (AId);

CREATE INDEX idx_actors_aid_gender2
ON Actors (AId) INCLUDE (Gender);

--The NOT EXISTS query is more efficient.
--It allows early termination as soon as a non-male actor is found, unlike GROUP BY which processes all rows.

--Q4.1
--Description:
--Movies of genre “Drama” released after 2010.
SELECT M.Title, M.PYear
FROM Movies M
JOIN MoviesGenres MG
ON M.MId = MG.MId
WHERE MG.Genre = 'Drama' AND M.PYear > 2010;

CREATE INDEX idx_movies_pyear4a
ON Movies (PYear) INCLUDE (Title);

CREATE INDEX idx_moviesgenres_genre4a
ON MoviesGenres (Genre) INCLUDE (MId);

--PYear and Genre are used in filters, while Title and MId are needed for output and joins.

--Q4.2
--Description:
--Female users over 30 years old.

SELECT UName, Age
FROM Users
WHERE Gender = 'F' AND Age > 30;

CREATE INDEX idx_users_gender_age
ON Users (Gender, Age) INCLUDE (UName);

--Gender and Age are used for filtering, while UName is included for output.