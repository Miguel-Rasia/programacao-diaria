-- LeetCode: Restaurant Growth
-- Dificuldade: Média
-- Objetivo: Obter o lucro total e médio nos últimos dias
WITH last_6_days AS (
    SELECT DISTINCT visited_on
    FROM Customer
    ORDER BY visited_on
    OFFSET 6
)

SELECT 
    c1.visited_on,
    SUM(c2.amount) amount,
    ROUND(SUM(c2.amount) / 7.0, 2) average_amount
FROM last_6_days  c1
LEFT JOIN Customer c2 ON c2.visited_on BETWEEN c1.visited_on - 6 AND c1.visited_on
GROUP BY c1.visited_on