CREATE DATABASE movies;
USE movies;

# SUBQUERIES
# Rating more than 9.3

SELECT * FROM movies
WHERE score = ( SELECT MAX(score) FROM movies );

# Find the movie which got highest profit
 
SELECT * FROM movies
WHERE (gross - budget) = (SELECT MAX(gross - budget) FROM movies);

# find how many movies having a rating > the avg of all the movies ratings( Find the count of above average movies)
SELECT COUNT(*) FROM movies
WHERE score > (SELECT AVG(score) FROM movies);

# Find the highest rated movie of 2000

SELECT * FROM movies
WHERE year = 2000 AND score = (SELECT MAX(score) FROM movies WHERE year = 2000);

# Get the percentage of votes for each movie compared to the total number of votes.

SELECT name, (votes/ (SELECT SUM(votes) FROM movies))*100 FROM movies;

# Display all movie names,genre, score and avg(score) of genre

SELECT name,genre,score,
(SELECT AVG(genre) FROM movies m2 WHERE m2.genre = m1.genre)
FROM movies m1;

# Find Genres having avg score > avg score of all the movies

SELECT genre, AVG(score)
FROM movies 
GROUP BY genre
HAVING AVG(score) > (SELECT AVG(score) FROM movies);



