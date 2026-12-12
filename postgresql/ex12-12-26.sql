-- LeetCode: Triangle Judgement
-- Dificuldade: Fácil
-- Objetivo: Identifique se é possível fazer um triângulo
SELECT
    *,
    CASE WHEN
        (x + y) > z AND (x + z) > y AND (y + z) > x THEN 'Yes'
        ELSE 'No'
        END AS triangle
FROM Triangle