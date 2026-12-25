CREATE DATABASE ecomm;
USE ecomm;
SHOW DATABASES;
SELECT * FROM customer_churn;
SELECT *
FROM customer_churn
WHERE WarehouseToHome IS NULL
OR HourSpendOnApp IS NULL
OR OrderAmountHikeFromlastYear IS NULL
OR DaySinceLastOrder IS NULL;
UPDATE customer_churn
SET WarehouseToHome = (
    SELECT ROUND(AVG(WarehouseToHome))
    FROM customer_churn
    WHERE WarehouseToHome IS NOT NULL
)
WHERE WarehouseToHome IS NULL;

UPDATE customer_churn
SET HourSpendOnApp = (
    SELECT ROUND(AVG(HourSpendOnApp))
    FROM customer_churn
    WHERE HourSpendOnApp IS NOT NULL
)
WHERE HourSpendOnApp IS NULL;

UPDATE customer_churn
SET OrderAmountHikeFromlastYear = (
SELECT ROUND(AVG(OrderAmountHikeFromlastYear))
FROM customer_churn
WHERE OrderAmountHikeFromlastYear IS NOT NULL
)
WHERE OrderAmountHikeFromlastYear IS NULL;

UPDATE customer_churn
SET DaySinceLastOrder = (
SELECT ROUND(AVG(DaySinceLastOrder))
FROM customer_churn
WHERE DaySinceLastOrder IS NOT NULL
)
WHERE DaySinceLastOrder IS NULL;
SET @avg1 = (SELECT ROUND(AVG(WarehouseToHome)) FROM customer_churn);
UPDATE customer_churn SET WarehouseToHome = @avg1 WHERE WarehouseToHome IS NULL;

SET @avg2 = (SELECT ROUND(AVG(HourSpendOnApp)) FROM customer_churn);
UPDATE customer_churn SET HourSpendOnApp = @avg2 WHERE HourSpendOnApp IS NULL;

SET @avg3 = (SELECT ROUND(AVG(OrderAmountHikeFromlastYear)) FROM customer_churn);
UPDATE customer_churn SET OrderAmountHikeFromlastYear = @avg3 WHERE OrderAmountHikeFromlastYear IS NULL;

SET @avg4 = (SELECT ROUND(AVG(DaySinceLastOrder)) FROM customer_churn);
UPDATE customer_churn SET DaySinceLastOrder = @avg4 WHERE DaySinceLastOrder IS NULL;
SET SQL_SAFE_UPDATES = 0;
SET @mode1 = (
SELECT Tenure
FROM customer_churn
WHERE Tenure IS NOT NULL
GROUP BY Tenure
ORDER BY COUNT(*) DESC
LIMIT 1
);

UPDATE customer_churn
SET Tenure = @mode1
WHERE Tenure IS NULL;


SET @mode2 = (
SELECT CouponUsed
FROM customer_churn
WHERE CouponUsed IS NOT NULL
GROUP BY CouponUsed
ORDER BY COUNT(*) DESC
LIMIT 1
);

UPDATE customer_churn
SET CouponUsed = @mode2
WHERE CouponUsed IS NULL;


SET @mode3 = (
SELECT OrderCount
FROM customer_churn
WHERE OrderCount IS NOT NULL
GROUP BY OrderCount
ORDER BY COUNT(*) DESC
LIMIT 1
);

UPDATE customer_churn
SET OrderCount = @mode3
WHERE OrderCount IS NULL;
DELETE FROM customer_churn
WHERE WarehouseToHome > 100;
UPDATE customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';



UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';
UPDATE customer_churn
SET PreferredOrderCat = 'Mobile Phone'
WHERE PreferredOrderCat = 'Mobile';
DESCRIBE customer_churn;
SELECT DISTINCT PreferredOrderCat
FROM customer_churn;
SHOW COLUMNS FROM customer_churn;
SELECT DISTINCT `PreferredOrderCat`
FROM `ecomm`.`customer_churn`;
SELECT DATABASE();
SELECT * FROM ecomm.customer_churn LIMIT 5;
SELECT DISTINCT PreferredOrderCat
FROM ecomm.customer_churn;
SHOW COLUMNS FROM ecomm.customer_churn;
UPDATE ecomm.customer_churn
SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';
UPDATE ecomm.customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';
UPDATE ecomm.customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';
ALTER TABLE customer_churn
RENAME COLUMN PreferedOrderCat TO PreferredOrderCat;
UPDATE ecomm.customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';
UPDATE ecomm.customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';
UPDATE ecomm.customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';
DESCRIBE ecomm.customer_churn;
ALTER TABLE ecomm.customer_churn
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;
ALTER TABLE ecomm.customer_churn
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;
SHOW COLUMNS FROM ecomm.customer_churn;
DESCRIBE ecomm.customer_churn;
ALTER TABLE ecomm.customer_churn
ADD ComplaintReceived INT;
ALTER TABLE ecomm.customer_churn
ADD COLUMN ChurnStatus VARCHAR(20);
ALTER TABLE ecomm.customer_churn
DROP COLUMN Churn;
SELECT COUNT(*) AS Total_Customers
FROM ecomm.customer_churn;
SELECT COUNT(*) AS Churned_Customers
FROM ecomm.customer_churn
WHERE ChurnStatus = 'Churned';
SELECT DISTINCT ChurnStatus
FROM ecomm.customer_churn;
UPDATE ecomm.customer_churn
SET ChurnStatus = CASE
WHEN Churn = 1 THEN 'Churned'
ELSE 'Not Churned'
END;
SHOW COLUMNS FROM ecomm.customer_churn;
ALTER TABLE ecomm.customer_churn
ADD COLUMN Churn BIT;
CREATE TABLE ecomm.customer_churn_backup LIKE ecomm.customer_churn;
UPDATE ecomm.customer_churn c
JOIN ecomm.customer_churn_backup b
ON c.CustomerID = b.CustomerID
SET c.Churn = b.Churn;
SELECT COUNT(*) FROM ecomm.customer_churn_backup;
SELECT
COUNT(*) AS Total_Customers,
SUM(Churn = 1) AS Churned_Customers,
SUM(Churn = 0) AS Retained_Customers
FROM ecomm.customer_churn;
SELECT
Gender,
COUNT(*) AS Total_Customers
FROM ecomm.customer_churn
GROUP BY Gender;
SELECT
CityTier,
COUNT(*) AS Total_Customers
FROM ecomm.customer_churn
GROUP BY CityTier
ORDER BY CityTier;
SELECT
MaritalStatus,
COUNT(*) AS Total_Customers
FROM ecomm.customer_churn
GROUP BY MaritalStatus;
SELECT
PreferredLoginDevice,
COUNT(*) AS Total_Customers
FROM ecomm.customer_churn
GROUP BY PreferredLoginDevice;
SELECT
PreferredPaymentMode,
COUNT(*) AS Total_Customers
FROM ecomm.customer_churn
GROUP BY PreferredPaymentMode;
SELECT
PreferredOrderCat,
COUNT(*) AS Total_Customers
FROM ecomm.customer_churn
GROUP BY PreferredOrderCat;
SELECT
ROUND(AVG(Tenure), 2) AS Average_Tenure
FROM ecomm.customer_churn;
SELECT
ROUND(AVG(SatisfactionScore), 2) AS Average_Satisfaction_Score
FROM ecomm.customer_churn;
SELECT
ROUND(AVG(CashbackAmount), 2) AS Average_Cashback
FROM ecomm.customer_churn;
USE ecomm;

CREATE TABLE customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount INT
);
INSERT INTO ecomm.customer_returns
(ReturnID, CustomerID, ReturnDate, RefundAmount)
VALUES
(1001, 50022, '2023-01-01', 2130),
(1002, 50316, '2023-01-23', 2000),
(1003, 51099, '2023-02-14', 2290),
(1004, 52321, '2023-03-08', 2510),
(1005, 52928, '2023-03-20', 3000),
(1006, 53749, '2023-04-17', 1740),
(1007, 54206, '2023-04-21', 3250),
(1008, 54838, '2023-04-30', 1990);
SELECT * FROM ecomm.customer_returns;
SELECT
    r.ReturnID,
    r.CustomerID,
    r.ReturnDate,
    r.RefundAmount,
    c.*
FROM ecomm.customer_returns r
INNER JOIN ecomm.customer_churn c
    ON r.CustomerID = c.CustomerID
WHERE c.Churn = 1
AND c.Complain = 1;