-- LeetCode: Biggest Single Number
-- Dificuldade: Fácil
-- Objetivo: Encontrar o maior número único na tabela
SELECT MAX(num) AS num
FROM (
    SELECT num
    FROM MyNumbers
    GROUP BY num
    HAVING COUNT(num) = 1
    ORDER BY num DESC
)