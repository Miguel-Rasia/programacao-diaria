-- LeetCode: Primary Department for Each Employee
-- Dificuldade: Fácil
-- Objetivo: Encontrar o departamento primário de cada funcionário
SELECT
    employee_id,
    department_id
FROM Employee
WHERE primary_flag = 'Y' OR employee_id IN 
    (SELECT employee_id 
    FROM Employee 
    GROUP BY employee_id
    HAVING COUNT(employee_id) = 1)