-- LeetCode: Customers Who Bought All Products
-- Dificuldade: Média
-- Objetivo: Encontrar quais clientes compraram todos os produtos
SELECT
    c.customer_id
FROM Customer c
GROUP BY c.customer_id
HAVING COUNT(DISTINCT c.product_key) = (SELECT COUNT(p.*) FROM Product p)