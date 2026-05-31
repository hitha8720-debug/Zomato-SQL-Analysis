-- 1. Total number of restaurants
SELECT COUNT(*) AS total_restaurants FROM zomato;

-- 2. Total unique cities
SELECT COUNT(DISTINCT City) AS total_cities FROM zomato;

-- 3. Top 10 cities by number of restaurants
SELECT City, COUNT(*) AS restaurant_count
FROM zomato
GROUP BY City
ORDER BY restaurant_count DESC
LIMIT 10;

-- 4. Average rating by city
SELECT City, ROUND(AVG("Aggregate rating"), 2) AS avg_rating
FROM zomato
GROUP BY City
ORDER BY avg_rating DESC
LIMIT 10;

-- 5. Distribution of rating categories
SELECT "Rating text", COUNT(*) AS count
FROM zomato
GROUP BY "Rating text"
ORDER BY count DESC;

-- 6. Most popular restaurants by votes
SELECT "Restaurant Name", City, Votes, "Aggregate rating"
FROM zomato
ORDER BY CAST(Votes AS INTEGER) DESC
LIMIT 10;

-- 7. Online delivery vs rating
SELECT "Has Online delivery",
       ROUND(AVG("Aggregate rating"), 2) AS avg_rating,
       COUNT(*) AS total
FROM zomato
GROUP BY "Has Online delivery";

-- 8. Table booking impact on ratings
SELECT "Has Table booking",
       ROUND(AVG("Aggregate rating"), 2) AS avg_rating,
       COUNT(*) AS total
FROM zomato
GROUP BY "Has Table booking";

-- 9. Most popular cuisines
SELECT Cuisines, COUNT(*) AS count
FROM zomato
GROUP BY Cuisines
ORDER BY count DESC
LIMIT 10;

-- 10. Cities with highest average cost
SELECT City,
       ROUND(AVG("Average Cost for two"), 2) AS avg_cost
FROM zomato
GROUP BY City
ORDER BY avg_cost DESC
LIMIT 10;

-- 11. Excellent rated restaurants with low cost
SELECT "Restaurant Name", City, Cuisines,
       "Average Cost for two", "Aggregate rating"
FROM zomato
WHERE "Rating text" = 'Excellent'
AND CAST("Average Cost for two" AS INTEGER) < 500
ORDER BY "Aggregate rating" DESC
LIMIT 10;

-- 12. Cities with most Poor rated restaurants
SELECT City, COUNT(*) AS poor_rated_count
FROM zomato
WHERE "Rating text" = 'Poor'
GROUP BY City
ORDER BY poor_rated_count DESC
LIMIT 10;