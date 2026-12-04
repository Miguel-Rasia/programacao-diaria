--LeetCode: Number of Distinct Subjects Taught by Each Teacher
--Dificuldade: Fácil
--Objetivo: Descobrir a quantia de matérias distintas que cada professor leciona
SELECT
    teacher_id,
    COUNT(DISTINCT subject_id) AS cnt
FROM Teacher
GROUP BY teacher_id