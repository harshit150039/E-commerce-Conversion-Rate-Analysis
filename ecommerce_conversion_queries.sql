USE ecommerce_analytics;

SELECT
    COUNT(*) AS Total_Sessions
FROM ecommerce_data;

SELECT COUNT(*) AS Total_Purchases
FROM ecommerce_data
WHERE Revenue = TRUE;

SELECT COUNT(*) AS Non_Purchase_Sessions
FROM ecommerce_data
WHERE Revenue = FALSE;

SELECT
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data;

SELECT
    VisitorType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY VisitorType
ORDER BY Conversion_Rate_Percentage DESC;


SELECT
    Month,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Month
ORDER BY Conversion_Rate_Percentage DESC;

SELECT
    TrafficType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY TrafficType
ORDER BY Conversion_Rate_Percentage DESC;

SELECT
    Region,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Region
ORDER BY Conversion_Rate_Percentage DESC;

SELECT
    Browser,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Browser
ORDER BY Conversion_Rate_Percentage DESC;


SELECT
    Browser,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Browser
ORDER BY Conversion_Rate_Percentage DESC;


SELECT
    OperatingSystems,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY OperatingSystems
ORDER BY Conversion_Rate_Percentage DESC;


SELECT
    SpecialDay,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY SpecialDay
ORDER BY Conversion_Rate_Percentage DESC;

SELECT
    Month,
    VisitorType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Month, VisitorType
ORDER BY Month, Conversion_Rate_Percentage DESC;

SELECT
    Month,
    VisitorType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Month, VisitorType
ORDER BY Month, Conversion_Rate_Percentage DESC; 

SELECT
    Weekend,
    VisitorType,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Weekend, VisitorType
ORDER BY Weekend, Conversion_Rate_Percentage DESC;

SELECT
    Revenue,
    COUNT(*) AS Total_Sessions,
    ROUND(AVG(PageValues), 2) AS Average_Page_Value,
    ROUND(AVG(BounceRates), 4) AS Average_Bounce_Rate,
    ROUND(AVG(ExitRates), 4) AS Average_Exit_Rate
FROM ecommerce_data
GROUP BY Revenue
ORDER BY Revenue DESC;

SELECT
    Administrative,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Administrative
ORDER BY Administrative;

SELECT
    Informational,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Informational
ORDER BY Informational;

SELECT
    ProductRelated,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY ProductRelated
ORDER BY ProductRelated;

SELECT
    Revenue,
    COUNT(*) AS Total_Sessions,
    ROUND(AVG(Administrative_Duration), 2) AS Avg_Administrative_Duration,
    ROUND(AVG(Informational_Duration), 2) AS Avg_Informational_Duration,
    ROUND(AVG(ProductRelated_Duration), 2) AS Avg_ProductRelated_Duration
FROM ecommerce_data
GROUP BY Revenue
ORDER BY Revenue DESC;


SELECT
    VisitorType,
    COUNT(*) AS Total_Sessions,
    ROUND(AVG(BounceRates), 4) AS Average_Bounce_Rate,
    ROUND(AVG(ExitRates), 4) AS Average_Exit_Rate,
    SUM(Revenue = TRUE) AS Total_Purchases
FROM ecommerce_data
GROUP BY VisitorType
ORDER BY Average_Bounce_Rate;

SELECT
    CASE
        WHEN PageValues = 0 THEN 'Zero Page Value'
        WHEN PageValues <= 10 THEN 'Low Page Value'
        WHEN PageValues <= 50 THEN 'Medium Page Value'
        ELSE 'High Page Value'
    END AS Page_Value_Category,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Page_Value_Category
ORDER BY Conversion_Rate_Percentage DESC;

SELECT
    CASE
        WHEN BounceRates <= 0.02 THEN 'Low Bounce Rate'
        WHEN BounceRates <= 0.05 THEN 'Medium Bounce Rate'
        ELSE 'High Bounce Rate'
    END AS Bounce_Rate_Category,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Bounce_Rate_Category
ORDER BY Conversion_Rate_Percentage DESC;

SELECT
    CASE
        WHEN ExitRates <= 0.02 THEN 'Low Exit Rate'
        WHEN ExitRates <= 0.05 THEN 'Medium Exit Rate'
        ELSE 'High Exit Rate'
    END AS Exit_Rate_Category,
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate_Percentage
FROM ecommerce_data
GROUP BY Exit_Rate_Category
ORDER BY Conversion_Rate_Percentage DESC;

SELECT
    COUNT(*) AS Total_Sessions,
    SUM(Revenue = TRUE) AS Total_Purchases,
    SUM(Revenue = FALSE) AS Non_Purchase_Sessions,
    ROUND(
        SUM(Revenue = TRUE) * 100.0 / COUNT(*), 2
    ) AS Overall_Conversion_Rate,
    ROUND(AVG(PageValues), 2) AS Average_Page_Value,
    ROUND(AVG(BounceRates), 4) AS Average_Bounce_Rate,
    ROUND(AVG(ExitRates), 4) AS Average_Exit_Rate
FROM ecommerce_data;

SELECT
    CASE
        WHEN Revenue = TRUE THEN 'Purchase'
        ELSE 'No Purchase'
    END AS Purchase_Status,
    COUNT(*) AS Total_Sessions,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ecommerce_data), 2
    ) AS Session_Percentage
FROM ecommerce_data
GROUP BY Revenue;
