/* CLEAN AND TRANSFORM 'Order_Item_Discount' To Decimal*/

SELECT
     TRY_CAST(REPLACE(Order_Item_Discount_Rate,'%','') AS DECIMAL(6,2))
FROM cosupply
GO

/* Segmant Orders BY Discount AMOUNT */

SELECT 
       CASE
          WHEN Order_Item_Discount = 0 THEN 'Without'
          WHEN Order_Item_Discount >0 AND Order_Item_Discount <= 100 THEN '1_100 Discount'
          WHEN Order_Item_Discount > 100 AND Order_Item_Discount <= 200 THEN '100_200 Discount'
          WHEN Order_Item_Discount > 200 AND Order_Item_Discount <=350 THEN '200_350 Discount'
          ELSE '>350-500 Discount'
       END AS Discount_Levels
FROM cosupply

GO

/*Calculate Shipping Variance METRICS FOR DELAYED ORDERS*/
SELECT Shipping_Mode,MONTH(order_date_DateOrders) AS MONTH,YEAR(order_date_DateOrders) AS YEAR,COUNT(*) AS TOTAL_ORDERS,
       ROUND(MIN(CAST(Days_for_shipping_real AS FLOAT)-CAST(Days_for_shipment_scheduled AS FLOAT)),2) AS MIN_Shipping_Variance,
       ROUND(MAX(CAST(Days_for_shipping_real AS FLOAT)-CAST(Days_for_shipment_scheduled AS FLOAT)),2) AS MAX_Shipping_Variance,
       ROUND(AVG(CAST(Days_for_shipping_real AS FLOAT)-CAST(Days_for_shipment_scheduled AS FLOAT)),2) AS AVG_Shipping_Variance,
       ROUND(STDEV(CAST(Days_for_shipping_real AS FLOAT)-CAST(Days_for_shipment_scheduled AS FLOAT)),2) AS STDEV_Shipping_Variance,
       SLA_Breach_Flag
FROM cosupply
WHERE SLA_Breach_Flag = 1
GROUP BY Shipping_Mode,
         MONTH(order_date_DateOrders),
         YEAR(order_date_DateOrders),
         SLA_Breach_Flag
ORDER BY Shipping_Mode,
         MONTH(order_date_DateOrders),
         YEAR(order_date_DateOrders)

GO

/* Extracting Time Dimensions*/
 SELECT  Shipping_Mode, 
         SLA_Breach_Flag,
         YEAR(order_date_DateOrders) AS ORDER_YEAR,
         MONTH(order_date_DateOrders) AS ORDER_MONTH
FROM cosupply