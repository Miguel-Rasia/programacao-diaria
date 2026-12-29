-- LeetCode: Friend Requests 2: Who Has the Most Friends
-- Dificuldade: Média
-- Objetivo: Encontrar quem tem a maior quantia de amigos e qual é essa quantia
SELECT
    accepter_id AS id,
    COUNT(*) AS num
FROM (
    SELECT accepter_id FROM RequestAccepted
    UNION ALL
    SELECT requester_id FROM RequestAccepted
)
GROUP BY id
ORDER BY num DESC
LIMIT 1