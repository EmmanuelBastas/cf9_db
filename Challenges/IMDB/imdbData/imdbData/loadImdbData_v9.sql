BULK INSERT Actors
FROM 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\Challenges\IMDB\imdbData\imdbData\actors.txt'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '|', ROWTERMINATOR = '\n');

BULK INSERT Directors
FROM 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\Challenges\IMDB\imdbData\imdbData\directors.txt'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '|', ROWTERMINATOR = '\n');

BULK INSERT Movies
FROM 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\Challenges\IMDB\imdbData\imdbData\movies.txt'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '|', ROWTERMINATOR = '\n');

BULK INSERT MoviesDirectors
FROM 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\Challenges\IMDB\imdbData\imdbData\movie_directors.txt'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '|', ROWTERMINATOR = '\n');

BULK INSERT MoviesGenres
FROM 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\Challenges\IMDB\imdbData\imdbData\movies_genre.txt'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '|', ROWTERMINATOR = '\n');

BULK INSERT Roles
FROM 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\Challenges\IMDB\imdbData\imdbData\roles.txt'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '|', ROWTERMINATOR = '\n');

BULK INSERT Users
FROM 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\Challenges\IMDB\imdbData\imdbData\users.txt'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '|', ROWTERMINATOR = '\n');

BULK INSERT UsersMovies
FROM 'C:\Users\manos\Desktop\Programming\AUEB (Coding Factory)\DataBases\Challenges\IMDB\imdbData\imdbData\user_movies.txt'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '|', ROWTERMINATOR = '\n');
