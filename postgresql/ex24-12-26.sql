-- LeetCode: Count Salary Categories
-- Dificuldade: Média
-- Objetivo: Encontrar a contagem de salários por categoria diferentes
SELECT
    c.category,
    COUNT(a.category) AS accounts_count
FROM (
    SELECT 
        CASE 
        WHEN income < 20000 THEN 'Low Salary'
        WHEN income <= 50000 THEN 'Average Salary'
        WHEN income > 50000 THEN 'High Salary'
        END AS category,
        account_id
    FROM Accounts
) a
RIGHT JOIN (
    SELECT 'Low Salary' AS category
    UNION ALL
    SELECT 'Average Salary'
    UNION ALL
    SELECT 'High Salary'
) c ON a.category = c.category
GROUP BY c.category
ORDER BY COUNT(a.category) DESC