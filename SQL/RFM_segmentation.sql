USE RetailCustomerSegmentation;

IF OBJECT_ID('rfm_segments', 'U') IS NOT NULL
    DROP TABLE rfm_segments;

WITH rfm_base AS
(
    SELECT
        c.customer_unique_id,
        DATEDIFF(
            DAY,
            MAX(o.order_purchase_timestamp),
            '2018-10-17'
        ) AS Recency,
        COUNT(DISTINCT o.order_id) AS Frequency,
        ROUND(SUM(oi.item_total_value),2) AS Monetary
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_unique_id
),
rfm_scores AS
(
    SELECT
        customer_unique_id,
        Recency,
        Frequency,
        Monetary,
        NTILE(5) OVER(ORDER BY Recency DESC) AS R_Score,
        NTILE(5) OVER(ORDER BY Frequency ASC) AS F_Score,
        NTILE(5) OVER(ORDER BY Monetary ASC) AS M_Score
    FROM rfm_base
)

SELECT
    customer_unique_id,
    Recency,
    Frequency,
    Monetary,
    R_Score,
    F_Score,
    M_Score,
    CASE
        WHEN R_Score >= 4 AND F_Score >= 4 AND M_Score >= 4 THEN 'Champions'
        WHEN F_Score >= 4 THEN 'Loyal Customers'
        WHEN M_Score >= 4 THEN 'Big Spenders'
        WHEN R_Score <= 2 THEN 'At Risk'
        ELSE 'Regular Customers'
    END AS Customer_Segment
INTO rfm_segments
FROM rfm_scores;


SELECT COUNT(*) AS TotalRows,
       COUNT(DISTINCT customer_unique_id) AS DistinctCustomers
FROM rfm_segments;