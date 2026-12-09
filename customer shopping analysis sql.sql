USE customer_shopping;
SHOW TABLES;

SELECT COUNT(*) 
FROM shopping;
SELECT *
FROM shopping
LIMIT 10;
SELECT 
    `Customer ID`,
    Age,
    Gender,
    Category,
    `Purchase Amount (USD)`
FROM shopping
LIMIT 10;
SELECT *
FROM shopping
WHERE Gender = 'Female';
SELECT *
FROM shopping
WHERE Season = 'Fall';
SELECT *
FROM shopping
WHERE Gender = 'Female'
AND Season = 'Fall';
SELECT *
FROM shopping
ORDER BY `Purchase Amount (USD)` DESC
LIMIT 10;
SELECT *
FROM shopping
ORDER BY Age ASC
LIMIT 10;
SELECT
    Gender,
    COUNT(*) AS Total_Customers
FROM shopping
GROUP BY Gender;
SELECT
    Category,
    SUM(`Purchase Amount (USD)`) AS Total_Sales
FROM shopping
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    Season,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending
FROM shopping
GROUP BY Season
ORDER BY Average_Spending DESC;
SELECT
    Category,
    COUNT(*) AS Total_Purchases,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue
FROM shopping
GROUP BY Category
ORDER BY Total_Revenue DESC;
SELECT
    Category,
    COUNT(*) AS Total_Purchases
FROM shopping
GROUP BY Category
HAVING COUNT(*) > 500;
SELECT
    Season,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending
FROM shopping
GROUP BY Season
HAVING AVG(`Purchase Amount (USD)`) > 60;
SELECT
    `Customer ID`,
    `Purchase Amount (USD)`,
    CASE
        WHEN `Purchase Amount (USD)` >= 80 THEN 'High Spender'
        WHEN `Purchase Amount (USD)` >= 50 THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS Spending_Category
FROM shopping
LIMIT 20;
SELECT
    Season,
    Gender,
    COUNT(*) AS Total_Purchases,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue
FROM shopping
GROUP BY Season, Gender
ORDER BY Season, Total_Revenue DESC;
SELECT
    `Customer ID`,
    Gender,
    Category,
    `Purchase Amount (USD)`
FROM shopping
WHERE `Purchase Amount (USD)` > (
    SELECT AVG(`Purchase Amount (USD)`)
    FROM shopping
);
SELECT
    Category,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending
FROM shopping
GROUP BY Category
HAVING AVG(`Purchase Amount (USD)`) = (
    SELECT MAX(category_average)
    FROM (
        SELECT AVG(`Purchase Amount (USD)`) AS category_average
        FROM shopping
        GROUP BY Category
    ) AS averages
);
SELECT
    Category,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue,
    RANK() OVER (
        ORDER BY SUM(`Purchase Amount (USD)`) DESC
    ) AS Revenue_Rank
FROM shopping
GROUP BY Category;
SELECT
    `Customer ID`,
    Gender,
    `Purchase Amount (USD)`,
    ROW_NUMBER() OVER (
        ORDER BY `Purchase Amount (USD)` DESC
    ) AS Spending_Position
FROM shopping
LIMIT 20;
SELECT
    `Customer ID`,
    Category,
    `Purchase Amount (USD)`,
    RANK() OVER (
        PARTITION BY Category
        ORDER BY `Purchase Amount (USD)` DESC
    ) AS Category_Rank
FROM shopping;
SELECT
    Gender,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue,
    RANK() OVER (
        ORDER BY SUM(`Purchase Amount (USD)`) DESC
    ) AS Revenue_Rank
FROM shopping
GROUP BY Gender;
CREATE TABLE customer_details (
    `Customer ID` INT PRIMARY KEY,
    `Customer Type` VARCHAR(30),
    `Loyalty Status` VARCHAR(20)
);
INSERT INTO customer_details
VALUES
(1, 'Regular', 'Gold'),
(2, 'New', 'Silver'),
(3, 'Regular', 'Bronze'),
(4, 'New', 'Gold'),
(5, 'Regular', 'Silver');
SELECT
    shopping.`Customer ID`,
    shopping.Gender,
    shopping.Category,
    customer_details.`Customer Type`,
    customer_details.`Loyalty Status`
FROM shopping
INNER JOIN customer_details
ON shopping.`Customer ID` = customer_details.`Customer ID`;
SELECT
    s.`Customer ID`,
    s.Gender,
    s.Category,
    c.`Customer Type`,
    c.`Loyalty Status`
FROM shopping s
INNER JOIN customer_details c
ON s.`Customer ID` = c.`Customer ID`;
SELECT
    s.`Customer ID`,
    s.Gender,
    c.`Customer Type`,
    c.`Loyalty Status`
FROM shopping s
LEFT JOIN customer_details c
ON s.`Customer ID` = c.`Customer ID`;
SELECT
    s.`Customer ID`,
    c.`Customer Type`,
    c.`Loyalty Status`
FROM shopping s
RIGHT JOIN customer_details c
ON s.`Customer ID` = c.`Customer ID`;
WITH category_analysis AS (
    SELECT
        Category,
        AVG(`Purchase Amount (USD)`) AS Average_Spending
    FROM shopping
    GROUP BY Category
)
SELECT
    Category,
    ROUND(Average_Spending, 2) AS Average_Spending
FROM category_analysis
WHERE Average_Spending > 60
ORDER BY Average_Spending DESC;
SELECT
    `Customer ID`,
    `Purchase Amount (USD)`,
    SUM(`Purchase Amount (USD)`) OVER (
        ORDER BY `Customer ID`
    ) AS Running_Total
FROM shopping
ORDER BY `Customer ID`
LIMIT 20;
SELECT
    `Customer ID`,
    `Purchase Amount (USD)`,
    SUM(`Purchase Amount (USD)`) OVER (
        ORDER BY `Customer ID`
    ) AS Running_Total
FROM shopping
ORDER BY `Customer ID`
LIMIT 20;
WITH category_sales AS (
    SELECT
        Category,
        SUM(`Purchase Amount (USD)`) AS Revenue
    FROM shopping
    GROUP BY Category
)
SELECT
    Category,
    Revenue,
    SUM(Revenue) OVER (
        ORDER BY Revenue DESC
    ) AS Cumulative_Revenue
FROM category_sales;
SELECT
    Category,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue,
    ROUND(
        SUM(`Purchase Amount (USD)`) * 100.0 /
        SUM(SUM(`Purchase Amount (USD)`)) OVER (),
        2
    ) AS Revenue_Percentage
FROM shopping
GROUP BY Category
ORDER BY Total_Revenue DESC;
SELECT
    Gender,
    COUNT(*) AS Total_Customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM shopping), 2
    ) AS Percentage
FROM shopping
GROUP BY Gender
ORDER BY Total_Customers DESC;
SELECT
    MIN(Age) AS Youngest_Customer,
    MAX(Age) AS Oldest_Customer,
    ROUND(AVG(Age), 2) AS Average_Age
FROM shopping;
SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55 and Above'
    END AS Age_Group,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending
FROM shopping
GROUP BY Age_Group
ORDER BY Total_Customers DESC;
SELECT
    COUNT(*) AS Total_Transactions,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Purchase,
    MAX(`Purchase Amount (USD)`) AS Highest_Purchase,
    MIN(`Purchase Amount (USD)`) AS Lowest_Purchase
FROM shopping;
SELECT
    Gender,
    COUNT(*) AS Transactions,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending
FROM shopping
GROUP BY Gender
ORDER BY Total_Revenue DESC;
SELECT
    Season,
    COUNT(*) AS Total_Purchases,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending
FROM shopping
GROUP BY Season
ORDER BY Total_Revenue DESC;
SELECT
    Season,
    Category,
    COUNT(*) AS Purchases
FROM shopping
GROUP BY Season, Category
ORDER BY Season, Purchases DESC;
SELECT
    `Subscription Status`,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue
FROM shopping
GROUP BY `Subscription Status`;
SELECT
    `Subscription Status`,
    COUNT(*) AS Total_Customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM shopping), 2
    ) AS Percentage
FROM shopping
GROUP BY `Subscription Status`;
SELECT
    `Discount Applied`,
    COUNT(*) AS Total_Purchases,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue
FROM shopping
GROUP BY `Discount Applied`;
SELECT
    `Promo Code Used`,
    COUNT(*) AS Total_Uses,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending
FROM shopping
GROUP BY `Promo Code Used`;
SELECT
    Category,
    COUNT(*) AS Total_Purchases,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue,
    ROUND(AVG(`Review Rating`), 2) AS Average_Rating
FROM shopping
GROUP BY Category
ORDER BY Total_Revenue DESC;
SELECT
    `Item Purchased`,
    COUNT(*) AS Total_Purchases,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue
FROM shopping
GROUP BY `Item Purchased`
ORDER BY Total_Purchases DESC
LIMIT 10;
SELECT
    Category,
    ROUND(AVG(`Review Rating`), 2) AS Average_Rating,
    MIN(`Review Rating`) AS Lowest_Rating,
    MAX(`Review Rating`) AS Highest_Rating
FROM shopping
GROUP BY Category
ORDER BY Average_Rating DESC;
SELECT
    `Frequency of Purchases`,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending
FROM shopping
GROUP BY `Frequency of Purchases`
ORDER BY Total_Customers DESC;
SELECT
    `Payment Method`,
    COUNT(*) AS Total_Transactions,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue
FROM shopping
GROUP BY `Payment Method`
ORDER BY Total_Transactions DESC;
SELECT
    CASE
        WHEN `Purchase Amount (USD)` >= 80 THEN 'High Spender'
        WHEN `Purchase Amount (USD)` >= 50 THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS Customer_Segment,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(`Purchase Amount (USD)`), 2) AS Average_Spending,
    SUM(`Purchase Amount (USD)`) AS Total_Revenue
FROM shopping
GROUP BY Customer_Segment
ORDER BY Total_Revenue DESC;
