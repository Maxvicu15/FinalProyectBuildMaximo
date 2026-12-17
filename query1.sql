SELECT
u.username,
b.build_name,
SUM(c.price * bc.quantity) AS total_price
FROM Users u
JOIN Builds b ON u.user_id = b.user_id
JOIN Build_Components bc ON b.build_id = bc.build_id
JOIN Components c ON bc.component_id = c.component_id
GROUP BY u.username, b.build_id, b.build_name
ORDER BY total_price DESC;