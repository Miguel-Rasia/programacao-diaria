-- LeetCode: Consecutive Numbers
-- Dificuldade: Média
-- Objetivo: Encontrar quais números apareceram 3 vezes consecutivamente no mínimo
SELECT DISTINCT
    l1.num AS ConsecutiveNums
FROM Logs l1
JOIN Logs l2 ON l2.id + 1 = l1.id
JOIN Logs l3 ON l3.id + 1 = l2.id
WHERE l1.num = l2.num AND l2.num = l3.num