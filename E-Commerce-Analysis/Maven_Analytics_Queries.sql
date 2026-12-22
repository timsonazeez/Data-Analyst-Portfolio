
-- MAVEN FUZZY FACTORY SQL ANALYSIS

-- QUESTION 1
-- What is the total number of unique order?

SELECT 
      COUNT(DISTINCT order_items.order_id) AS Total_Order
FROM order_items;

-- QUESTION 2
-- What is the total revenue generated?

SELECT
     SUM(order_items.price_usd) AS Total_Revenue
FROM order_items;

-- QUESTION 3
-- Which five product generate the higest revenue?

SELECT
     products.product_name,
     SUM(order_items.price_usd) AS Total_Revenue
FROM 
     order_items
JOIN
     products
ON
   products.product_id = order_items.product_id
GROUP BY
      products.product_name
ORDER BY 
       Total_Revenue DESC
;

-- QUESTION 4
-- Which product categorries or product types perform best, where available?

SELECT
      products.product_name,
      COUNT(order_items.order_item_id) AS Total_Unit_Sold,
      ROUND(SUM(order_items.price_usd), 2) AS Total_Revenue,
      ROUND(SUM(order_items.cogs_usd), 2) AS Total_Cost,
      ROUND(SUM(order_items.price_usd - order_items.cogs_usd), 2) AS Total_profit
FROM
    order_items
JOIN
    products
ON 
    products.product_id = order_items.product_id
GROUP BY
     products.product_name
ORDER BY
     Total_profit DESC;
     
-- QUESTION 5
-- Which marketing sources generate the most website sessions?

 SELECT
    utm_source,
    COUNT(website_session_id) AS total_sessions
FROM website_sessions
GROUP BY utm_source
ORDER BY total_sessions DESC
LIMIT 1;

-- QUESTION 6
-- Which device type generates the most website traffic

SELECT
    device_type,
    COUNT(website_session_id) AS total_sessions
FROM website_sessions
GROUP BY device_type
ORDER BY total_sessions DESC
LIMIT 1;

-- QUESTION 7
-- What is the website-session to order conversion rate?
SELECT
    COUNT(DISTINCT orders_mav.website_session_id) AS Converted_session,
    COUNT(DISTINCT website_sessions.website_session_id) AS total_sessions,
    
    ROUND(COUNT(DISTINCT orders_mav.website_session_id) * 100 /    
                COUNT(DISTINCT website_sessions.website_session_id), 2) AS Conversion_Rate
    
FROM 
    website_sessions
LEFT JOIN 
    orders_mav
ON
  orders_mav.website_session_id = website_sessions.website_session_id;

-- QUESTION 8
-- What is the total number and value of refunds?

SELECT 
      COUNT(order_item_refunds.order_item_id) AS Total_refunds,
      ROUND(SUM(order_item_refunds.refund_amount_usd), 2) AS Total_refund_amount
FROM
    order_item_refunds;
    
-- QUESTION 9
-- Which months recorded the highest and lowest revenue?

SELECT
      DATE_FORMAT(created_at, '%Y-%m') AS month,
      SUM(order_items.price_usd) AS Total_Revenue
FROM
    order_items
GROUP BY
    DATE_FORMAT(created_at, '%Y-%m')
ORDER BY
    Total_Revenue DESC
LIMIT 1;

SELECT
      DATE_FORMAT(created_at, '%Y-%m') AS month,
      SUM(order_items.price_usd) AS Total_Revenue
FROM
    order_items
GROUP BY
    DATE_FORMAT(created_at, '%Y-%m')
ORDER BY
    Total_Revenue ASC
LIMIT 1;

-- QUESTION 10
-- What is the average order value?

SELECT
      ROUND(SUM(order_items.price_usd) / COUNT(DISTINCT order_id), 2) AS Average_order
FROM
    order_items;

