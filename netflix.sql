-- create databse named netflix_project and use it 
CREATE DATABASE netflix_project;
USE netflix_project;

CREATE TABLE content (
    id INT AUTO_INCREMENT PRIMARY KEY,
    show_id VARCHAR(10),
    type VARCHAR(20),
    title TEXT,
    director TEXT,
    cast TEXT,
    country TEXT,
    date_added DATETIME,
    release_year INT,
    rating VARCHAR(10),
    duration VARCHAR(20),
    listed_in TEXT,
    description TEXT,
    year_added INT,
    month_name VARCHAR(20),
    main_genre VARCHAR(50),
    duration_int FLOAT
);
SELECT COUNT(*) FROM content;
SELECT * FROM content LIMIT 10;

-- 1. How many total records are in the dataset?
SELECT COUNT(*) AS TOTAL_RECORD FROM content;


-- 2. How many Movies and TV Shows are there?
SELECT TYPE, COUNT(*) AS TOTAL 
FROM CONTENT
GROUP BY TYPE;
 
-- 3. What are all unique countries in the dataset?
SELECT DISTINCT COUNTRY
FROM CONTENT;

-- 4. What are the different content ratings available?
SELECT DISTINCT RATING
FROM CONTENT;

-- 5. What is the range of release years (min and max)?
SELECT MIN(RELEASE_YEAR) , MAX(RELEASE_YEAR)
FROM CONTENT;

-- 6. Which type of content is more: Movies or TV Shows?
SELECT TYPE,COUNT(*) AS TOTAL 
FROM CONTENT
GROUP BY TYPE
ORDER BY TOTAL DESC;

-- 7. What is the percentage split between Movies and TV Shows?
SELECT TYPE , COUNT(*) AS TOTAL, 
ROUND (COUNT(8)* 100 / (SELECT COUNT(*) FROM CONTENT),2) AS PERCENTAGE 
FROM CONTENT
GROUP BY TYPE;

-- 8. Which rating is most common on Netflix?
SELECT RATING, COUNT(*) AS TOTAL
FROM CONTENT
GROUP BY RATING 
ORDER BY TOTAL DESC
LIMIT 1;

-- 9. Which country produces the most Netflix content?
SELECT COUNTRY , COUNT(*) AS TOTAL
FROM CONTENT
GROUP BY COUNTRY
ORDER BY TOTAL DESC
LIMIT 1;

-- 10. Which are the top 10 countries by number of titles?
SELECT COUNTRY,COUNT(*) AS TOTAL
FROM CONTENT 
GROUP BY COUNTRY
ORDER BY TOTAL DESC
LIMIT 10;

-- 11. How has Netflix content grown year by year?
SELECT RELEASE_YEAR, COUNT(*) AS TOTAL 
FROM CONTENT
GROUP BY RELEASE_YEAR
ORDER BY RELEASE_YEAR;

-- 12. In which year was the highest content added?
SELECT RELEASE_YEAR, COUNT(*) AS TOTAL 
FROM CONTENT
GROUP BY RELEASE_YEAR
ORDER BY TOTAL DESC
LIMIT 1;

-- 13. How many titles were added after 2015?
SELECT COUNT(*) AS TOTAL 
FROM CONTENT
WHERE RELEASE_YEAR > 2015;

-- 14. What is the monthly distribution of content additions?
SELECT MONTH_NAME , COUNT(*) AS TOTAL
FROM CONTENT
GROUP BY MONTH_NAME
ORDER BY TOTAL DESC;

-- 15. Which years show sudden growth or drop in content?
SELECT RELEASE_YEAR, COUNT(*) AS TOTAL
FROM CONTENT
GROUP BY RELEASE_YEAR
ORDER BY RELEASE_YEAR;

-- 16. What are the top 10 most common genres?
SELECT main_genre, COUNT(*) AS total
FROM content
GROUP BY main_genre
ORDER BY total DESC
LIMIT 10;


-- 17. Which genre is most popular in Movies vs TV Shows?
SELECT type, main_genre, COUNT(*) AS total
FROM content
GROUP BY type, main_genre
ORDER BY type, total DESC;

-- 18. Is Netflix focused on a few genres or diverse genres?
SELECT COUNT(DISTINCT main_genre) AS total_genres
FROM content;

-- 19. Which directors have the highest number of titles?
SELECT director, COUNT(*) AS total
FROM content
GROUP BY director
ORDER BY total DESC
LIMIT 10;

-- 20. What is the relationship between country and genre (which country specializes in what)?
SELECT country, main_genre, COUNT(*) AS total
FROM content
GROUP BY country, main_genre
ORDER BY country, total DESC;
