--LeetCode: Users Active for the Past 30 Days 1
--Dificuldade: Fácil
--Objetivo: Encontrar a quantia de usuários ativos por dia nos últimos 30 dias
Select
    activity_date AS day,
    COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date > '2019-06-27' AND activity_date <= '2019-07-27'
GROUP BY activity_date