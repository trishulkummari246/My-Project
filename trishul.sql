show tables in sales;

DESCRIBE sales.retail_store_inventory;
SELECT * FROM sales.retail_store_inventory;
SELECT DISTINCT * FROM sales.retail_store_inventory;

SELECT *
FROM sales.retail_store_inventory
WHERE Unitssold IS NOT NULL;

SELECT *
FROM sales.retail_store_inventory
WHERE 'Units Sold' IS NOT NULL;

SELECT `Product ID`, SUM(`Units Sold`) AS total_sales
FROM sales.retail_store_inventory
GROUP BY `Product ID`
ORDER BY total_sales DESC;

SELECT 
    MONTH(date) AS month,
    SUM(`Units Sold`) AS total_sales
FROM sales.retail_store_inventory
GROUP BY MONTH(date)
ORDER BY month;

SELECT 
    `Product ID`,
    SUM(`Units Sold`) / AVG(`Inventory Level`) AS turnover
FROM sales.retail_store_inventory
GROUP BY  `Product ID`;

SELECT 
    `Product ID`,
    `Store ID`,
	`Inventory Level`,
    `Units Sold`,
    CASE 
        WHEN `Inventory Level` < `Units Sold` THEN 'Stockout Risk'
        ELSE 'OK'
    END AS status
FROM sales.retail_store_inventory;