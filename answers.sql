-- Question 1: Achieving 1NF (Transforming ProductDetail by splitting the 'Products' column)
-- NOTE: The exact function for string splitting (e.g., STRING_SPLIT, UNNEST) 
-- depends on the specific SQL database being used (SQL Server, PostgreSQL, etc.).

SELECT
    T.OrderID,
    T.CustomerName,
    S.value AS SingleProduct -- 'value' holds the single product name after splitting
FROM
    ProductDetail T
CROSS APPLY
    STRING_SPLIT(T.Products, ',') S;

-- --- End of Question 1 --- --

-- Question 2: Achieving 2NF (Decomposing OrderDetails to remove the partial dependency)
-- The original table OrderDetails violates 2NF because CustomerName depends only on OrderID.
-- We must decompose it into two tables: Orders (Order header) and OrderItems (Line items).

-- STEP 1: Create the Orders table (removes the partial dependency)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(255)
);

-- STEP 2: Populate the Orders table
INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT
    OrderID,
    CustomerName
FROM
    OrderDetails;

-- STEP 3: Create the OrderItems table (holds the full dependency)
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(255),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- STEP 4: Populate the OrderItems table
INSERT INTO OrderItems (OrderID, Product, Quantity)
SELECT
    OrderID,
    Product,
    Quantity
FROM
    OrderDetails;

-- --- End of Question 2 --- --
