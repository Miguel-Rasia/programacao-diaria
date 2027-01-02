-- LeetCode: Find Users With Valid E-Mails
-- Dificuldade: Fácil
-- Objetivo: Encontrar usuários com e-mails válidos, isto é, possui o domínio '@leetcode.com' e alguns caracteres especiais
SELECT *
FROM Users
WHERE mail ~ '^[a-zA-Z]+[a-zA-Z0-9_.-]*@leetcode\.com$'