--LeetCode: Classes With at Least 5 Students
--Dificuldade: Fácil
--Objetivo: Encontrar quais matérias possuem no mínimo 5 estudantes
SELECT
    class
FROM Courses
GROUP BY class
HAVING COUNT(student) >= 5