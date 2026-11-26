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

-- Q9. Viewing records with user names and show titles.
SELECT v.view_id, u.full_name, s.title, v.minutes_watched
FROM views v
JOIN users u ON v.user_id = u.user_id
JOIN shows s ON v.show_id = s.show_id;

-- Q10. Total minutes watched per genre.
SELECT s.genre, SUM(v.minutes_watched) AS total_minutes
FROM views v
JOIN shows s ON v.show_id = s.show_id
GROUP BY s.genre
ORDER BY total_minutes DESC;

-- Q11. The single most-watched show by number of plays.
SELECT s.title, COUNT(*) AS play_count
FROM views v
JOIN shows s ON v.show_id = s.show_id
GROUP BY s.show_id, s.title
ORDER BY play_count DESC, s.show_id
LIMIT 1;

-- Q12. Number of viewing records per subscription plan.
SELECT u.plan, COUNT(*) AS view_count
FROM views v
JOIN users u ON v.user_id = u.user_id
GROUP BY u.plan
ORDER BY view_count DESC;

-- Q13. The three most-engaged users by total minutes watched.
SELECT u.full_name, SUM(v.minutes_watched) AS total_minutes
FROM views v
JOIN users u ON v.user_id = u.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_minutes DESC, u.user_id
LIMIT 3;

-- Q14. Users with no viewing records.
SELECT u.full_name
FROM users u
LEFT JOIN views v ON u.user_id = v.user_id
WHERE v.view_id IS NULL
ORDER BY u.user_id;

-- Q15. Users paying more than the average monthly subscription price.
SELECT full_name, monthly_price
FROM users
WHERE monthly_price > (SELECT AVG(monthly_price) FROM users)
ORDER BY user_id;
