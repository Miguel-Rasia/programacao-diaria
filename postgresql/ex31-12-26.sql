-- LeetCode: Patients With a Condition
-- Dificuldade: Fácil
-- Objetivo: Descobrir o nome e o id dos pacientes que tem diabetes
SELECT *
FROM Patients
WHERE conditions LIKE 'DIAB1%' OR conditions LIKE '% DIAB1%'