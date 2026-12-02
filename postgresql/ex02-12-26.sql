--LeetCode: Queries Quality and Percentage
--Dificuldade: Fácil
--Objetivo: Descobrir a qualidade média das consultas e a porcentagem das com avaliação baixa
SELECT
    query_name,
    ROUND(AVG(quality), 2) AS quality,
    ROUND(SUM(poor)::NUMERIC * 100 / COUNT(*), 2) AS poor_query_percentage
FROM (
    SELECT
        query_name,
        rating::NUMERIC / position AS quality,
        CASE WHEN
            rating < 3 THEN 1
            ELSE 0
            END AS poor
    FROM Queries
)
GROUP BY query_name
ORDER BY quality ASC