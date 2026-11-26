-- Q1. All Premium users' names.
SELECT full_name FROM users WHERE PLAN = 'Premium';

-- Q2. All users whose age is missing.
SELECT * FROM users WHERE age IS NULL;

-- Q3. Total monthly revenue from active users only.
SELECT SUM(monthly_price) AS total_monthly_revenue
FROM users
WHERE is_active = 1;

-- Q4. Average show rating.
-- AVG ignores NULL ratings: 1 unrated show is excluded from this average.
SELECT AVG(rating) AS average_rating
FROM shows;

-- Q5. Number of users on each subscription plan.
SELECT plan, COUNT(*) AS user_count
FROM users
GROUP BY plan;

-- Q6. Average rating per genre, ordered from highest to lowest.
SELECT genre, AVG(rating) AS average_rating
FROM shows
GROUP BY genre
ORDER BY average_rating DESC;

-- Q7. Genres containing more than two shows.
SELECT genre, COUNT(*) AS show_count
FROM shows
GROUP BY genre
HAVING COUNT(*) > 2;

-- Q8. Average minutes watched per device, highest first.
SELECT device, AVG(minutes_watched) AS average_minutes
FROM views
GROUP BY device
ORDER BY average_minutes DESC;
