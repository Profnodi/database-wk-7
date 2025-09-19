-- Create a temporary table to store the normalized data
CREATE TABLE ProductDetail_1NF AS
SELECT 
    OrderID,
    CustomerName,
    TRIM(Product) AS Product
FROM (
    SELECT 
        OrderID,
        CustomerName,
        UNNEST(STRING_TO_ARRAY(Products, ',')) AS Product
    FROM ProductDetail
) AS normalized_data;

-- Step 1: Create Orders table (removes partial dependency)
CREATE TABLE Orders AS
SELECT DISTINCT 
    OrderID,
    CustomerName
FROM OrderDetails
ORDER BY OrderID;

-- Step 2: Create OrderProducts table (contains only full dependencies)
CREATE TABLE OrderProducts AS
SELECT 
    OrderID,
    Product,
    Quantity
FROM OrderDetails
ORDER BY OrderID, Product;

-- Step 3: Verify the new structure
SELECT 'Orders Table:' AS Table_Name;
SELECT * FROM Orders;

SELECT 'OrderProducts Table:' AS Table_Name;
SELECT * FROM OrderProducts;