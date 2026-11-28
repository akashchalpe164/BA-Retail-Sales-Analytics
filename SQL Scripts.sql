


DROP TABLE Sales;
CREATE TABLE Sales (
    Order_ID BIGINT NOT NULL,
    Item_Type VARCHAR(50),
    Units_Sold INT,
    Unit_Price DECIMAL(10,2),
    Unit_Cost DECIMAL(10,2),
    Total_Revenue DECIMAL(15,2),
    Total_Cost DECIMAL(15,2),
    Total_Profit DECIMAL(15,2)
    
);

SELECT * FROM Sales;

SELECT Order_ID, COUNT(*) AS Duplicate_Count
FROM Sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;

SELECT *,
       COUNT(*) AS Duplicate_Count
FROM Sales
GROUP BY Order_ID, Item_Type, Units_Sold,
         Unit_Price, Unit_Cost, Total_Revenue,
         Total_Cost, Total_Profit
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE item_type IS NULL) AS missing_item_type,
    COUNT(*) FILTER (WHERE units_sold IS NULL) AS missing_units_sold,
    COUNT(*) FILTER (WHERE unit_price IS NULL) AS missing_unit_price,
    COUNT(*) FILTER (WHERE unit_cost IS NULL) AS missing_unit_cost,
    COUNT(*) FILTER (WHERE total_revenue IS NULL) AS missing_total_revenue,
    COUNT(*) FILTER (WHERE total_cost IS NULL) AS missing_total_cost,
    COUNT(*) FILTER (WHERE total_profit IS NULL) AS missing_total_profit
FROM sales;

SELECT
    COUNT(*) FILTER (WHERE TRIM(item_type) = '') AS blank_item_type
FROM sales;

SELECT DISTINCT item_type
FROM sales
ORDER BY item_type;

WITH Region_Sales AS (
    SELECT
        o.region,
        SUM(s.total_revenue) AS total_sales,
        SUM(s.total_profit) AS total_profit
    FROM orders o
    INNER JOIN sales s
        ON o.order_id = s.order_id
    GROUP BY o.region
)
SELECT *
FROM Region_Sales
ORDER BY total_sales DESC;

SELECT
    order_id,
    item_type,
    total_revenue
FROM sales
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM sales
)
ORDER BY total_revenue DESC;

SELECT *
FROM sales
WHERE total_revenue = (
    SELECT MAX(total_revenue)
    FROM sales
);

SELECT
    order_id,
    item_type,
    total_revenue,
    ROW_NUMBER() OVER (
        ORDER BY total_revenue DESC
    ) AS row_num
FROM sales;

SELECT
    order_id,
    item_type,
    total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS sales_rank
FROM sales;

 SELECT
    order_id,
    item_type,
    total_revenue,
    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS dense_rank
FROM sales;

SELECT
    order_id,
    total_revenue,
    ROUND(
        AVG(total_revenue) OVER (
            ORDER BY order_id
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS moving_average
FROM sales;



CREATE TABLE Orders (
    
    Region VARCHAR(100),
    Country VARCHAR(100),
    Sales_Channel VARCHAR(50),
    Order_Priority VARCHAR(20),
    Order_Date VARCHAR(30),
	Order_ID BIGINT,
    Ship_Date VARCHAR(30)
);

SELECT * FROM Orders;


SELECT Order_ID, COUNT(*) AS Duplicate_Count
FROM Orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;

SELECT *,
       COUNT(*) AS Duplicate_Count
FROM Orders
GROUP BY Order_ID, Region, Country,
         Sales_Channel, Order_Priority,
         Order_Date, Ship_Date
HAVING COUNT(*) > 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE Orders
SET Order_Priority = CASE
    WHEN Order_Priority = 'C' THEN 'Critical'
    WHEN Order_Priority = 'L' THEN 'Low'
    WHEN Order_Priority = 'M' THEN 'Medium'
    WHEN Order_Priority = 'H' THEN 'High'
    ELSE Order_Priority
END
WHERE Order_Priority IN ('C', 'L', 'M', 'H') ;  

SELECT DISTINCT Order_Priority
FROM Orders; 

SELECT * FROM Orders ;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE region IS NULL) AS missing_region,
    COUNT(*) FILTER (WHERE country IS NULL) AS missing_country,
    COUNT(*) FILTER (WHERE sales_channel IS NULL) AS missing_sales_channel,
    COUNT(*) FILTER (WHERE order_priority IS NULL) AS missing_order_priority,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_date,
    COUNT(*) FILTER (WHERE ship_date IS NULL) AS missing_ship_date
FROM orders;

SELECT
    COUNT(*) FILTER (WHERE TRIM(region) = '') AS blank_region,
    COUNT(*) FILTER (WHERE TRIM(country) = '') AS blank_country,
    COUNT(*) FILTER (WHERE TRIM(sales_channel) = '') AS blank_sales_channel,
    COUNT(*) FILTER (WHERE TRIM(order_priority) = '') AS blank_order_priority,
    COUNT(*) FILTER (WHERE TRIM(order_date) = '') AS blank_order_date,
    COUNT(*) FILTER (WHERE TRIM(ship_date) = '') AS blank_ship_date
FROM orders;

SELECT DISTINCT order_priority
FROM orders
ORDER BY order_priority;

SELECT order_date, COUNT(*) AS total_records
FROM orders
GROUP BY order_date
ORDER BY order_date
LIMIT 20;

SELECT ship_date, COUNT(*) AS total_records
FROM orders
GROUP BY ship_date
ORDER BY ship_date
LIMIT 20;

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'orders'
AND column_name IN ('order_date', 'ship_date');

SELECT
    o.order_id,
    o.region,
    o.country,
    o.sales_channel,
    o.order_priority,
    s.item_type,
    s.units_sold,
    s.unit_price,
    s.total_revenue,
    s.total_cost,
    s.total_profit
FROM orders o
INNER JOIN sales s
ON o.order_id = s.order_id;

SELECT
    o.order_id,
    o.region,
    o.country,
    o.sales_channel,
    o.order_priority,
    s.item_type,
    s.units_sold,
    s.total_revenue,
    s.total_profit
FROM orders o
LEFT JOIN sales s
ON o.order_id = s.order_id;

WITH Item_Analysis AS (
    SELECT
        item_type,
        SUM(units_sold) AS total_units,
        SUM(total_revenue) AS total_revenue,
        SUM(total_profit) AS total_profit
    FROM sales
    GROUP BY item_type
)
SELECT *
FROM Item_Analysis
ORDER BY total_revenue DESC;

SELECT
    o.region,
    s.order_id,
    s.item_type,
    s.total_revenue,
    RANK() OVER (
        PARTITION BY o.region
        ORDER BY s.total_revenue DESC
    ) AS region_rank
FROM orders o
INNER JOIN sales s
ON o.order_id = s.order_id;

CREATE TABLE final_analytical_dataset AS
SELECT
    o.order_id,
    o.region,
    o.country,
    o.sales_channel,
    o.order_priority,
    o.order_date,
    o.ship_date,
    s.item_type,
    s.units_sold,
    s.unit_price,
    s.unit_cost,
    s.total_revenue,
    s.total_cost,
    s.total_profit
FROM orders o
INNER JOIN sales s
ON o.order_id = s.order_id;

SELECT COUNT(*) AS total_records
FROM final_analytical_dataset;

SELECT *
FROM final_analytical_dataset
LIMIT 10;

