-- Ranking Functions Example
SELECT 
    customer_id,
    name,
    region,
    amount,
    RANK() OVER (PARTITION BY region ORDER BY amount DESC) as sales_rank
FROM customers 
JOIN transactions USING (customer_id);

-- Aggregate Functions Example  
SELECT 
    sale_date,
    amount,
    SUM(amount) OVER (ORDER BY sale_date) as running_total
FROM transactions;