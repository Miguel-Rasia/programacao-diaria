--LeetCode: Percentages of Users Attended a Contest
--Dificuldade: Fácil
--Objetivo: Descobrir a porcentagem de cada usuário em um total
SELECT 
    r.contest_id,
    ROUND(COUNT(DISTINCT r.user_id)::NUMERIC * 100 / (SELECT COUNT(user_id) FROM Users), 2) AS percentage
FROM Register r
GROUP BY r.contest_id
ORDER BY percentage DESC, r.contest_id