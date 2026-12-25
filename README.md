SELECT * FROM customer_churn;
2. Data Cleaning
Performed data cleaning to improve data quality and consistency.

Steps
1. Identified missing values in important columns.
2. Handled missing numerical values using Mean Imputation.
3. Handled missing categorical values using Mode Imputation.
4. Removed outliers from the "WarehouseToHome" column where values were greater than 100.
5. Corrected inconsistent values in categorical columns.

Columns considered for missing value treatment

- WarehouseToHome
- HourSpendOnApp
- OrderAmountHikeFromlastYear
- DaySinceLastOrder
- Tenure
- CouponUsed
- OrderCount

3. Data Transformation

Performed the following transformation operations:

1. Standardized values in "PreferredLoginDevice".
2. Standardized values in "PreferredPaymentMode".
3. Standardized order category values.
4. Renamed "PreferedOrderCat" to "PreferredOrderCat".
5. Renamed "HourSpendOnApp" to "HoursSpentOnApp".
6. Added a "ComplaintReceived" column.
7. Added a "ChurnStatus" column.
8. Removed the original "Churn" and "Complain" columns as part of the transformation steps.

4. Data Exploration and Analysis

Used SQL queries to explore customer information and understand customer behaviour.

1 Total Customers

SELECT COUNT(*) AS Total_Customers
FROM ecomm.customer_churn;


4.2 Gender-wise Customer Analysis

SELECT Gender, COUNT(*) AS Total_Customers
FROM ecomm.customer_churn
GROUP BY Gender;


4.3 City Tier Analysis

SELECT CityTier, COUNT(*) AS Total_Customers
FROM ecomm.customer_churn
GROUP BY CityTier
ORDER BY CityTier;




Also explored customer information using SQL queries for:

- Marital Status
- Preferred Login Device
- Preferred Payment Mode
- Preferred Order Category
- Average Customer Tenure
- Average Satisfaction Score
- Average Cashback Amount
- Customer Complaints

5. Customer Returns Table Creation

Created a new table named "customer_returns" in the "ecomm" database.

CREATE TABLE customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount INT
);

Inserted Return Records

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

Verified the inserted records:

SELECT * FROM ecomm.customer_returns;

6. Joining Customer Returns with Customer Details
