-- Total Revenue
SELECT SUM(close_value) AS Total_Revenue
FROM sales_pipeline;

-- Revenue by Sector
SELECT
    sector,
    SUM(close_value) AS Revenue
FROM sales_pipeline sp
JOIN accounts a
ON sp.account = a.account
GROUP BY sector
ORDER BY Revenue DESC;

-- Top Sales Agents
SELECT
    sales_agent,
    SUM(close_value) AS Revenue
FROM sales_pipeline
GROUP BY sales_agent
ORDER BY Revenue DESC;

-- Deal Status Summary
SELECT
    deal_stage,
    COUNT(*) AS Total_Deals
FROM sales_pipeline
GROUP BY deal_stage;

-- Revenue by Product
SELECT
    product,
    SUM(close_value) AS Revenue
FROM sales_pipeline
GROUP BY product
ORDER BY Revenue DESC;