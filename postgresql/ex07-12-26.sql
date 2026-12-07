--LeetCode: Find Followers Count
--Dificuldade: Fácil
--Objetivo: Encontrar a quantia de seguidores para cada usuário
SELECT 
    user_id,
    COUNT(follower_id) AS followers_count
FROM Followers
GROUP BY user_id
ORDER BY user_id