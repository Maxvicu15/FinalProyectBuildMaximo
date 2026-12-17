SELECT
b.build_name,
AVG(r.rating) AS average_rating,
COUNT(r.review_id) AS total_reviews
FROM Builds b
JOIN Build_Reviews r ON b.build_id = r.build_id
GROUP BY b.build_id, b.build_name
ORDER BY average_rating DESC;