SELECT
c.component_name,
cat.category_name,
SUM(bc.quantity) AS total_used
FROM Components c
JOIN Categories cat ON c.category_id = cat.category_id
JOIN Build_Components bc ON c.component_id = bc.component_id
GROUP BY c.component_id, c.component_name, cat.category_name
ORDER BY total_used DESC;