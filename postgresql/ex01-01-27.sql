-- LeetCode: Delete Duplicate Emails
-- Dificuldade: Fácil
-- Objetivo: Não exibir emails repetidos
DELETE FROM Person
WHERE id NOT IN (
    SELECT MIN(id)
    FROM Person
    GROUP BY email
)