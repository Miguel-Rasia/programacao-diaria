--LeetCode: Project Employees 1
--Dificuldade: Fácil
--Objetivo: Para cada projeto da empresa, descobrir qual a média de experiência do grupo.
SELECT 
    p.project_id,
    ROUND(AVG(e.experience_years), 2) AS average_years
FROM Project p
LEFT JOIN Employee e 
    ON e.employee_id = p.employee_id
GROUP BY
    p.project_id