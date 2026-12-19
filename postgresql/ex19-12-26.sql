-- LeetCode: Game Play Analysis IV
-- Dificuldade: Média
-- Objetivo: Encontrar a porcentagem de jogadores que logaram novamente um dia depois da primeira vez
SELECT
    ROUND(1.0 * COUNT(player_id) / (SELECT COUNT(DISTINCT player_id) FROM Activity), 2) AS fraction
FROM Activity
WHERE (player_id, event_date) IN (
    SELECT player_id, MIN(event_date) + 1
    FROM Activity
    GROUP BY player_id
)