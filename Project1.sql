SELECT  * FROM train
----------------------------------------------------------------------
SELECT 
      count(DISTINCT "Order ID") AS "N_Order",
      count(DISTINCT "Customer ID") AS "N_Customer",
      count(DISTINCT "Product ID") AS "N_Product"
FROM train 
----------------------------------------------------------------------
SELECT 
     Category,
     Sum(Sales)
FROM train 
GROUP BY Category
ORDER BY Sum(Sales) DESC
----------------------------------------------------------------------
----------------------------------------------------------------------  
    
CREATE VIEW vw_Category_Sales AS

SELECT
    "Category",
    "Sub-Category",

    COUNT(DISTINCT "Order ID") AS Total_Orders,

    SUM("Sales") AS Total_Sales

FROM train

GROUP BY
    "Category",
    "Sub-Category";

SELECT *
FROM vw_Category_Sales;
----------------------------------------------------------------------
SELECT
    "Order ID",
    "Order Date",
    "Ship Date",

    JULIANDAY(
        SUBSTR("Ship Date", 7, 4) || '-' ||
        SUBSTR("Ship Date", 4, 2) || '-' ||
        SUBSTR("Ship Date", 1, 2)
    )
    -
    JULIANDAY(
        SUBSTR("Order Date", 7, 4) || '-' ||
        SUBSTR("Order Date", 4, 2) || '-' ||
        SUBSTR("Order Date", 1, 2)
    ) AS Shipping_Days

FROM train;
----------------------------------------------------------------------
SELECT
    "Ship Mode",

    ROUND(
        AVG(
            JULIANDAY(
                SUBSTR("Ship Date", 7, 4) || '-' ||
                SUBSTR("Ship Date", 4, 2) || '-' ||
                SUBSTR("Ship Date", 1, 2)
            )
            -
            JULIANDAY(
                SUBSTR("Order Date", 7, 4) || '-' ||
                SUBSTR("Order Date", 4, 2) || '-' ||
                SUBSTR("Order Date", 1, 2)
            )
        ), 2
    ) AS Avg_Shipping_Days

FROM train

GROUP BY "Ship Mode"

ORDER BY Avg_Shipping_Days;
----------------------------------------------------------------------
SELECT 
      "Ship Mode",
      COUNT(DISTINCT "Order ID") AS Total_Orders,
      SUM(Sales) AS "Total Sales",
      ROUND(
          AVG(
            JULIANDAY(
                SUBSTR("Ship Date", 7, 4) || '-' ||
                SUBSTR("Ship Date", 4, 2) || '-' ||
                SUBSTR("Ship Date", 1, 2)
            )
            -
            JULIANDAY(
                SUBSTR("Order Date", 7, 4) || '-' ||
                SUBSTR("Order Date", 4, 2) || '-' ||
                SUBSTR("Order Date", 1, 2)
            ) 
            ),2
            )AS "Shipping_Days"
            FROM train
            GROUP BY "Ship Mode"

ORDER BY Shipping_Days;
      
