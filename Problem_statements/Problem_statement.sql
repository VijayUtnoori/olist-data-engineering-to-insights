USE Olist_DataWarehouse
--Q1)How does customer satisfaction differ between orders delivered early, on time, and late?
--CTE1-SELECT 
WITH delivery_performance AS (
    SELECT 
        R.score_status,
        CASE 
            WHEN O.delivery_variance_days = 0 THEN 'On time'
            WHEN O.delivery_variance_days > 0 THEN 'Early'
            ELSE 'Delay'
        END AS delivery_status
    FROM gold.fact_orders O
    LEFT JOIN gold.fact_reviews R 
    ON O.order_id = R.order_id)
    --Counting the review score 
SELECT 
    score_status,--(excellent ,avg,low review score aggregation)
    COUNT(CASE WHEN delivery_status = 'Early' THEN 1 END) AS Early,
    COUNT(CASE WHEN delivery_status = 'On time' THEN 1 END) AS [On time],
    COUNT(CASE WHEN delivery_status = 'Delay' THEN 1 END) AS Delay
FROM delivery_performance
WHERE score_status IS NOT NULL
GROUP BY score_status;
---Q2)How does the combination of freight cost and delivery performance affect customer satisfaction?

--reduce the grain order_item level to order level
WITH freight_summary AS(
SELECT
order_id,
SUM(freight_value) AS Total_freight_cost
FROM gold.fact_order_items
GROUP BY order_id
),

order_level_summary AS(
SELECT 
    R.score_status,
    CASE WHEN S.Total_freight_cost<=100 THEN 'Low freight_value'
         WHEN S.Total_freight_cost<=200 THEN 'Medium freight_value'
         ELSE 'High freight_value'
         END AS freight_value_status,
            CASE 
            WHEN O.delivery_variance_days = 0 THEN 'On time'
            WHEN O.delivery_variance_days > 0 THEN 'Early'
            ELSE 'Delay'
        END AS delivery_status
        --protect the order level grain
FROM gold.fact_orders O
LEFT JOIN freight_summary S
ON O.order_id=S.order_id
LEFT JOIN gold.fact_reviews R
ON O.order_id=R.order_id
)
--counting review score 3 category's (early ,on time ,delay)
SELECT
    score_status,
    freight_value_status,
    COUNT(CASE WHEN delivery_status = 'Early' THEN 1 END) AS Early,
    COUNT(CASE WHEN delivery_status = 'On time' THEN 1 END) AS [On time],
    COUNT(CASE WHEN delivery_status = 'Delay' THEN 1 END) AS Delay
 FROM order_level_summary
 WHERE score_status IS NOT NULL
 GROUP BY freight_value_status,score_status
 ORDER BY score_status,freight_value_status

--================================
--Q3)-How does customer satisfaction vary across geographic regions, and how do delivery performance and freight cost contribute to these regional differences?
WITH freight_summary AS (--order item level summary)
    SELECT
        order_key,
        SUM(freight_value) AS Total_freight_cost
    FROM gold.fact_order_items
    GROUP BY order_key),

--order level grain
order_level AS (--order level
    SELECT
        C.customer_region,
        R.score_status,
        CASE 
            WHEN O.delivery_variance_days = 0 THEN 'On time'
            WHEN O.delivery_variance_days > 0 THEN 'Early'
            ELSE 'Delay' 
        END AS delivery_status,
        CASE 
            WHEN I.Total_freight_cost IS NULL THEN 'Unknown freight_value'
            WHEN I.Total_freight_cost <= 100 THEN 'Low freight_value'
            WHEN I.Total_freight_cost <= 200 THEN 'Medium freight_value'
            ELSE 'High freight_value'
        END AS freight_value_status
        --protect order level grain
    FROM gold.fact_orders O
    LEFT JOIN gold.dim_customers C
        ON O.customer_key = C.customer_key
    LEFT JOIN freight_summary I
        ON O.order_key = I.order_key
    LEFT JOIN gold.fact_reviews R
        ON O.order_key = R.order_key
    WHERE C.customer_region IS NOT NULL 
      AND R.score_status IS NOT NULL)
         
      --Couting the review score
SELECT  
    customer_region,
    score_status,
    freight_value_status,
    COUNT(CASE WHEN delivery_status = 'On time' THEN 1 END) AS [On time],
    COUNT(CASE WHEN delivery_status = 'Early' THEN 1 END) AS [Early],
    COUNT(CASE WHEN delivery_status = 'Delay' THEN 1 END) AS Delay,
    COUNT(*) AS Total_reviews
FROM order_level
GROUP BY customer_region,score_status,freight_value_status
ORDER BY customer_region DESC,score_status,freight_value_status;


--=============================================
--Q4)How does customer satisfaction change when customers experience both above-average freight costs and delivery delays?

--reduce the order level grain
WITH freight_summary AS (
    SELECT
        order_id,
        SUM(freight_value) AS order_freight_cost
    FROM gold.fact_order_items
    GROUP BY order_id
),


order_summary AS(
SELECT 
    O.order_id,
    R.score_status,
    O.delivery_variance_days,
    S.order_freight_cost,
    AVG(S.order_freight_cost) OVER() AS overall_avg_freight


    --joining tables 
FROM gold.fact_orders O
INNER JOIN gold.fact_reviews R
ON O.order_id=R.order_id
LEFT JOIN freight_summary S
ON O.order_id=S.order_id
WHERE score_status IS NOT NULL
),


Comparision AS(
SELECT 
        order_id,
        score_status,
        CASE 
            WHEN delivery_variance_days >= 0 THEN 'On time/Early'
            ELSE 'Delay' 
        END AS delivery_status,
        CASE 
            WHEN order_freight_cost > overall_avg_freight THEN 'Above Avg'
            WHEN order_freight_cost < overall_avg_freight THEN 'Below Avg'
            ELSE 'Normal avg'
        END AS freight_cost_status
    FROM order_summary)


SELECT
    Freight_Cost_Status,
    delivery_status,
    score_status,
    COUNT(*) AS Total_Orders
    --Total_Orders
FROM Comparision
GROUP BY    
    Freight_Cost_Status,
    delivery_status,
    score_status
ORDER BY Freight_Cost_Status,
    delivery_status,
    score_status
 --==========================================
 --Q5)How does seller-to-customer distance relate to delivery delays and customer satisfaction?
--======================================================================================

--reduce the order_item level grain  using max distance
WITH order_distance AS (
    SELECT 
        order_id,
        MAX(distance_km) AS max_distance_km
    FROM gold.vw_order_item_logistics
    GROUP BY order_id
),


distance_summary AS (
    SELECT  
    --creating 4 accotding to the distance range buckets
        CASE 
            WHEN D.max_distance_km >= 0 AND D.max_distance_km <= 250 THEN 'Local'
            WHEN D.max_distance_km > 250 AND D.max_distance_km <= 750 THEN 'Regional'
            WHEN D.max_distance_km > 750 AND D.max_distance_km <= 1500 THEN 'Long distance'
            ELSE 'Remote'
        END AS distance_tier,
        CASE 
            WHEN O.delivery_variance_days >= 0 THEN 'Early/On time'
            ELSE 'Late / Undelivered'
        END AS delivery_status,
        R.review_score


    FROM gold.fact_orders O
    LEFT JOIN gold.fact_reviews R
        ON O.order_id = R.order_id
    LEFT JOIN order_distance D
        ON O.order_id = D.order_id


    WHERE R.review_score IS NOT NULL) --AND D.max_distance_km IS NOT NULL)


--COUNTING Review score
SELECT
    distance_tier,
    COUNT(CASE WHEN delivery_status = 'Early/On time' THEN 1 END) AS [Early/On time],
    COUNT(CASE WHEN delivery_status = 'Late / Undelivered' THEN 1 END) AS [Late / Undelivered],
    COUNT(*) AS Total_Reviews,
    ROUND(AVG(CAST(review_score AS FLOAT)), 2) AS avg_review_score
FROM distance_summary
GROUP BY distance_tier
ORDER BY avg_review_score DESC;


--=================================================
--)Which geographic regions experience the largest changes in customer satisfaction across years and quarters,
--and are these changes associated with delivery delays or freight costs?

--reduce the order_item level grain
--CTE-1
WITH order_summary AS( 
    SELECT
        order_key, 
        SUM(CAST(freight_value AS FLOAT)) AS order_freight
    FROM gold.fact_order_items 
    GROUP BY order_key),
    --joined the tables and define columns
--CTE2
combination AS(
    SELECT
        O.order_key,
        C.customer_region,
        S.order_freight,
        CAST(R.review_score AS FLOAT) AS review_score,
        DATEPART(YEAR, O.purchased_at) AS purchase_year,
        DATEPART(QUARTER, O.purchased_at) AS purchase_quarter,
        CASE 
            WHEN O.delivery_variance_days >= 0 THEN 'Early/on time' 
            WHEN O.delivery_variance_days < 0 THEN 'Late'
            ELSE 'Not delivered/cancelled'
        END AS status
    --Protect the grain
    FROM gold.fact_orders O
    LEFT JOIN gold.dim_customers C
        ON O.customer_key = C.customer_key
    LEFT JOIN gold.fact_reviews R
        ON O.order_key = R.order_key
    LEFT JOIN order_summary S
        ON O.order_key = S.order_key
    WHERE O.purchased_at IS NOT NULL 
      AND C.customer_region IS NOT NULL),
--CTE3
Quarterly_analysis AS (
    SELECT
        customer_region,
        purchase_year,
        purchase_quarter,
        COUNT(DISTINCT order_key) AS total_orders,
        ROUND(AVG(review_score), 2) AS avg_review_score,
        ROUND(AVG(order_freight), 2) AS avg_order_freight,
        ROUND(
            COUNT(DISTINCT CASE WHEN status = 'Late' THEN order_key END) * 100.0 /
            NULLIF(COUNT(DISTINCT CASE WHEN status IN ('Early/on time', 'Late') THEN order_key END), 0),
        2) AS late_delivery_pct
    FROM combination
    GROUP BY customer_region, purchase_year, purchase_quarter
    HAVING COUNT(DISTINCT order_key) >= 30)
    --SELECTING AL
SELECT 
customer_region,
purchase_year,
purchase_quarter,
total_orders,
avg_review_score,
   LAG(avg_review_score) OVER (PARTITION BY customer_region ORDER BY purchase_year, purchase_quarter) AS pq_avg_review_score,
   ROUND(avg_review_score - LAG(avg_review_score) OVER (PARTITION BY customer_region ORDER BY purchase_year, purchase_quarter), 2) AS score_change_qoq,
avg_order_freight,
late_delivery_pct
FROM Quarterly_analysis
ORDER BY customer_region,purchase_year,purchase_quarter;










