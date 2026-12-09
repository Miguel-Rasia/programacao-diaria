-- LeetCode: Product Sales Analysis 3
-- Dificuldade: Média
-- Objetivo: Encontrar todas as vendas de um produto em seu primeiro ano de venda
SELECT 
    product_id,
    year AS first_year,
    quantity,
    price
FROM Sales
WHERE (product_id, year) IN (
    SELECT
        product_id,
        MIN(year)
    FROM Sales
    GROUP BY product_id
)