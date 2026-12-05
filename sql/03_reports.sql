SELECT
    c.name AS category,
    COUNT(t.id) AS total_txns,
    SUM(t.amount) AS total_spent
FROM categories c
LEFT JOIN transactions t ON c.id = t.category_id
GROUP BY c.name
ORDER BY total_spent DESC NULLS LAST;
