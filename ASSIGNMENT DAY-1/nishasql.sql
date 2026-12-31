
--Customers Table--
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY ,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    registration_date DATE DEFAULT (CURRENT_DATE)
);
--Products table--
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);
--EMPLOYEES table--
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary > 0)
);
--ORDERS table--
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE DEFAULT (CURRENT_DATE),
    status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    CHECK (status IN ('Pending', 'Completed', 'Cancelled'))
);
--ORDER_ITEMS--
CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price > 0),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

--PAYMENTS table--
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    payment_date DATE DEFAULT (CURRENT_DATE),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);
--SHOW TABLES--
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE';

---task2--
--insert Customerstable values--
INSERT INTO Customers
(customer_id, name, email, city, registration_date)
VALUES
(1, 'Arun', 'arun@gmail.com', 'Chennai', '2025-01-10'),
(2, 'Priya', 'priya@gmail.com', 'Madurai', '2027-01-15'),
(3, 'Karthik', 'karthik@gmail.com', 'Coimbatore', '2022-02-01'),
(4, 'Divya', 'divya@gmail.com', 'Chennai', '2026-02-10'),
(5, 'Rahul', 'rahul@gmail.com', 'Salem', '2023-03-05'),
(6, 'Meena', 'meena@gmail.com', 'Trichy', '2024-03-15'),
(7, 'Vijay', 'vijay@gmail.com', 'Chennai', '2021-04-01'),
(8, 'Anitha', 'anitha@gmail.com', 'Erode', '2023-04-12'),
(9, 'Suresh', 'suresh@gmail.com', 'Madurai', '2025-05-01'),
(10, 'Nisha', 'nisha@gmail.com', 'Tirunelveli', '2026-05-15');
--insert Products values--
INSERT INTO Products
(product_id, product_name, category, price, stock) VALUES
(101, 'Laptop', 'Electronics', 50000, 20),
(102, 'Mobile', 'Electronics', 15000, 30),
(103, 'Headphones', 'Electronics', 2000, 50),
(104, 'Keyboard', 'Accessories', 1000, 40),
(105, 'Mouse', 'Accessories', 500, 60),
(106, 'Chair', 'Furniture', 5000, 15),
(107, 'Table', 'Furniture', 8000, 10),
(108, 'Watch', 'Accessories', 3000, 25);

SELECT * FROM Products;

--insert Employees values--
INSERT INTO Employees
(employee_id, name, department, salary) VALUES
(201, 'Ramesh', 'Sales', 30000),
(202, 'Kavitha', 'HR', 35000),
(203, 'Sanjay', 'IT', 50000),
(204, 'Lakshmi', 'Sales', 32000),
(205, 'Manoj', 'IT', 45000);

SELECT * FROM Employees;

--insert  Orders values--
INSERT INTO Orders
(order_id, customer_id, order_date, status)VALUES
(1001, 1, '2025-06-01', 'Completed'),
(1002, 2, '2027-02-10', 'Completed'),
(1003, 3, '2022-03-15', 'Pending'),
(1004, 4, '2026-03-20', 'Completed'),
(1005, 5, '2023-04-10', 'Cancelled'),
(1006, 6, '2024-05-12', 'Completed'),
(1007, 7, '2021-05-01', 'Pending'),
(1008, 8, '2023-06-18', 'Completed'),
(1009, 9, '2025-07-05', 'Completed'),
(1010, 10, '2026-06-20', 'Completed');

SELECT * FROM Orders;

--insert  Order_Items values--
INSERT INTO Order_Items
(item_id, order_id, product_id, quantity, unit_price)VALUES
(1, 1001, 101, 1, 50000),
(2, 1001, 103, 2, 2000),
(3, 1002, 102, 1, 15000),
(4, 1002, 105, 1, 500),
(5, 1003, 104, 2, 1000),
(6, 1004, 106, 1, 5000),
(7, 1005, 107, 1, 8000),
(8, 1006, 108, 2, 3000),
(9, 1007, 102, 1, 15000),
(10, 1008, 103, 1, 2000),
(11, 1009, 101, 1, 50000),
(12, 1010, 105, 2, 500),
(13, 1003, 105, 1, 500),
(14, 1004, 104, 1, 1000),
(15, 1006, 104, 2, 1000);

SELECT * FROM Order_Items

--insert  Order_Items values--
INSERT INTO Payments
(payment_id, order_id, amount, payment_date)VALUES
(1, 1001, 54000, '2025-06-05'),
(2, 1002, 15500, '2027-02-12'),
(3, 1003, 2500, '2022-03-18'),
(4, 1004, 6000, '2026-03-22'),
(5, 1005, 8000, '2023-04-15'),
(6, 1006, 8000, '2024-05-15'),
(7, 1007, 15000, '2021-04-20'),
(8, 1008, 2000, '2023-06-20'),
(9, 1009, 50000, '2025-07-08'),
(10, 1010, 1000, '2026-06-25');

SELECT * FROM Payments;

--Add a new column to Customers--
ALTER TABLE Customers ADD COLUMN phone_number VARCHAR(15);

SELECT * FROM Customers;

--Modify column datatype--
ALTER TABLE Products ALTER COLUMN category TYPE VARCHAR(100);

SELECT column_name, data_type, character_maximum_length FROM information_schema.columns
WHERE table_name = 'products' AND column_name = 'category';

--Rename a column--

ALTER TABLE Employees
RENAME COLUMN name TO employee_name;

SELECT * FROM Employees;

--Increase product prices by 10%--

UPDATE Products SET price = price * 1.10 WHERE category = 'Electronics';

SELECT * FROM Products WHERE category = 'Electronics';

--Delete Cancelled Orders--

DELETE FROM Order_ItemsWHERE order_id IN (
    SELECT order_id FROM Orders
    WHERE status = 'Cancelled'
);
--Delete related Payments--
DELETE FROM Payments WHERE order_id IN (SELECT order_id FROM Orders WHERE status = 'Cancelled');

--Delete Cancelled Orders--
DELETE FROM Orders WHERE status = 'Cancelled';

SELECT * FROM Orders;

---INSERT – Add a new product
INSERT INTO Products
(product_id, product_name, category, price, stock)
VALUES(109, 'Printer', 'Electronics', 12000, 10);

--UPDATE – Change its price
UPDATE Products  SET price = 15000 WHERE product_id = 109;

--DELETE – Remove the product
DELETE FROM Products WHERE product_id = 109;

--Task 3
--Display customers who are from Chennai.
SELECT * FROM Customers WHERE city = 'Chennai';
--Retrieve products whose price is between ₹500 and ₹5,000.
SELECT * FROM Products WHERE price BETWEEN 500 AND 5000;
--Display the total number of customers in each city.
SELECT city, COUNT(*) AS total_customers FROM Customers GROUP BY city ORDER BY city;
--Calculate the average, minimum, and maximum product price.
SELECT
    AVG(price) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM Products;
--Calculate the total revenue generated from orders
SELECT SUM(quantity * unit_price) AS total_revenue FROM Order_Items;
--Display customer names in uppercase.
SELECT UPPER(name) AS customer_name FROM Customers;
--Extract the year and month from order dates.
SELECT order_id, order_date,
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month
FROM Orders;
--Display the number of days since each customer's registration.
SELECT
    customer_id,
    name,
    registration_date,
    CURRENT_DATE - registration_date AS days_since_registration
FROM Customers;
--Find customers whose names contain the letter 'a'.
SELECT * FROM Customers WHERE name ILIKE '%a%';
--Display the total number of orders placed each month
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY order_year, order_month;

--Task 4
--22
SELECT
    Customers.name,
    Orders.order_id,
    Orders.order_date,
    Orders.status
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;
--23
SELECT
    Customers.name,
    Orders.order_id,
    Orders.order_date,
    Orders.status
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;
--24
SELECT
    Products.product_name,
    Order_Items.quantity
FROM Products
INNER JOIN Order_Items
ON Products.product_id = Order_Items.product_id;
--25
SELECT
    Customers.customer_id,
    Customers.name
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;
--26
SELECT
    product_id,
    product_name,
    price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);
--27
SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > (
    SELECT AVG(order_count)
    FROM (
        SELECT
            c2.customer_id,
            COUNT(o2.order_id) AS order_count
        FROM Customers c2
        LEFT JOIN Orders o2
        ON c2.customer_id = o2.customer_id
        GROUP BY c2.customer_id
    ) AS customer_orders
);

--28
SELECT
    Customers.customer_id,
    Customers.name,
    SUM(Order_Items.quantity * Order_Items.unit_price) AS total_purchase
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id
INNER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
GROUP BY Customers.customer_id, Customers.name
ORDER BY total_purchase DESC;
--29
SELECT
    Products.product_id,
    Products.product_name
FROM Products
LEFT JOIN Order_Items
ON Products.product_id = Order_Items.product_id
WHERE Order_Items.item_id IS NULL;

--Task 5
--30
WITH CustomerPurchases AS (
    SELECT
        c.customer_id,
        c.name,
        SUM(oi.quantity * oi.unit_price) AS total_purchase
    FROM Customers c
    INNER JOIN Orders o
    ON c.customer_id = o.customer_id
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.name
)
SELECT *
FROM CustomerPurchases
WHERE total_purchase > 20000;
--31
WITH CustomerSales AS (
    SELECT
        c.customer_id,
        c.name,
        SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM Customers c
    INNER JOIN Orders o
    ON c.customer_id = o.customer_id
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.name
)
SELECT *
FROM CustomerSales
ORDER BY total_sales DESC
LIMIT 5;
--32
WITH MonthlyRevenue AS (
    SELECT
        EXTRACT(YEAR FROM o.order_date) AS year,
        EXTRACT(MONTH FROM o.order_date) AS month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM Orders o
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY
        EXTRACT(YEAR FROM o.order_date),
        EXTRACT(MONTH FROM o.order_date)
)
SELECT *
FROM MonthlyRevenue
ORDER BY year, month;
--33
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.quantity) AS total_quantity
    FROM Products p
    INNER JOIN Order_Items oi
    ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT *
FROM ProductSales
WHERE total_quantity > (
    SELECT AVG(total_quantity)
    FROM ProductSales
);
--34
WITH OrderCount AS (
    SELECT
        customer_id,
        COUNT(*) AS total_orders
    FROM Orders
    GROUP BY customer_id
),
CustomerRevenue AS (
    SELECT
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM Orders o
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY o.customer_id
)
SELECT
    c.customer_id,
    c.name,
    COALESCE(oc.total_orders, 0) AS total_orders,
    COALESCE(cr.total_revenue, 0) AS total_revenue
FROM Customers c
LEFT JOIN OrderCount oc
ON c.customer_id = oc.customer_id
LEFT JOIN CustomerRevenue cr
ON c.customer_id = cr.customer_id
ORDER BY c.customer_id;


--Task 6

--35
SELECT
    employee_name,
    department,
    salary,
    AVG(salary) OVER (PARTITION BY department) AS department_avg_salary
FROM Employees;
--36
SELECT
    product_name,
    price,
    RANK() OVER (ORDER BY price DESC) AS product_rank
FROM Products;
--37
SELECT
    employee_name,
    department,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM Employees;
--38
SELECT
    order_id,
    item_id,
    quantity * unit_price AS revenue,
    SUM(quantity * unit_price) OVER (
        ORDER BY order_id, item_id
    ) AS running_total
FROM Order_Items;
--39
WITH LatestOrders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date DESC, order_id DESC
        ) AS row_num
    FROM Orders
)
SELECT *
FROM LatestOrders
WHERE row_num = 1;
--40
SELECT
    product_name,
    category,
    price,
    RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS category_rank
FROM Products;
--41
WITH MonthlyRevenue AS (
    SELECT
        DATE_TRUNC('month', o.order_date)::DATE AS revenue_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM Orders o
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY DATE_TRUNC('month', o.order_date)
),
RevenueComparison AS (
    SELECT
        revenue_month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY revenue_month
        ) AS previous_month_revenue
    FROM MonthlyRevenue
)
SELECT
    revenue_month,
    revenue,
    previous_month_revenue,
    revenue - previous_month_revenue AS revenue_difference
FROM RevenueComparison
ORDER BY revenue_month;

--task7
--42
CREATE VIEW Customer_Order_Summary AS
SELECT
    c.name AS customer_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_purchase_amount
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
LEFT JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name;

SELECT * FROM Customer_Order_Summary;
--43
CREATE VIEW Product_Stock_Status AS
SELECT
    product_id,
    product_name,
    category,
    stock
FROM Products;
--44
CREATE VIEW Monthly_Revenue AS
SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS revenue_month,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Orders o
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_date);

SELECT * FROM Monthly_Revenue ORDER BY revenue_month;
--45
SELECT * FROM Customer_Order_Summary ORDER BY total_purchase_amount DESC;

SELECT * FROM Product_Stock_Status WHERE stock < 20;

SELECT * FROM Monthly_Revenue ORDER BY total_revenue DESC LIMIT 1;

SELECT * FROM Customer_Order_Summary WHERE order_count > 1;

--Task 8
--46
CREATE PROCEDURE GetCustomerOrders(IN p_customer_id INT)
LANGUAGE SQL
AS $$
    SELECT *
    FROM Orders
    WHERE customer_id = p_customer_id;
$$;

CALL GetCustomerOrders(1);
--47
CREATE OR REPLACE PROCEDURE UpdateProductPrice(
    IN p_product_id INT,
    IN p_percentage NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_percentage <= -100 THEN
        RAISE EXCEPTION 'Percentage must be greater than -100';
    END IF;

    UPDATE Products
    SET price = price + (price * p_percentage / 100)
    WHERE product_id = p_product_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Product ID not found';
    END IF;
END;
$$;

-- Increase price by 10%
CALL UpdateProductPrice(101, 10);

-- Decrease price by 10%
CALL UpdateProductPrice(102, -10);
--48
CREATE OR REPLACE PROCEDURE RegisterNewOrder(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_quantity INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_order_id INT;
    v_item_id INT;
    v_price NUMERIC(10,2);
    v_stock INT;
BEGIN
    IF p_quantity <= 0 THEN
        RAISE EXCEPTION 'Quantity must be greater than zero';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM Customers
        WHERE customer_id = p_customer_id
    ) THEN
        RAISE EXCEPTION 'Customer ID not found';
    END IF;

    SELECT price, stock
    INTO v_price, v_stock
    FROM Products
    WHERE product_id = p_product_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Product ID not found';
    END IF;

    IF v_stock < p_quantity THEN
        RAISE EXCEPTION 'Insufficient stock';
    END IF;

    SELECT COALESCE(MAX(order_id), 1000) + 1
    INTO v_order_id
    FROM Orders;

    SELECT COALESCE(MAX(item_id), 0) + 1
    INTO v_item_id
    FROM Order_Items;

    INSERT INTO Orders (order_id, customer_id, order_date, status)
    VALUES (v_order_id, p_customer_id, CURRENT_DATE, 'Pending');

    INSERT INTO Order_Items
        (item_id, order_id, product_id, quantity, unit_price)
    VALUES
        (v_item_id, v_order_id, p_product_id, p_quantity, v_price);

    UPDATE Products
    SET stock = stock - p_quantity
    WHERE product_id = p_product_id;
END;
$$;

CALL RegisterNewOrder(1, 103, 2);

SELECT * FROM Orders
ORDER BY order_id DESC;

SELECT * FROM Order_Items
ORDER BY item_id DESC;

SELECT * FROM Products
WHERE product_id = 103;
--49
-- Execute Q46
CALL GetCustomerOrders(1);

-- Execute Q47: Increase product 103 price by 5%
CALL UpdateProductPrice(103, 5);

-- Execute Q48: Register a new order
CALL RegisterNewOrder(1, 104, 2);
--50
BEGIN;

CALL RegisterNewOrder(1, 104, 2);

COMMIT;

--Task 9
--51
CREATE OR REPLACE FUNCTION reduce_product_stock()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE Products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_reduce_stock
AFTER INSERT ON Order_Items
FOR EACH ROW
EXECUTE FUNCTION reduce_product_stock();
--52
CREATE OR REPLACE FUNCTION check_product_stock()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.stock < 0 THEN
        RAISE EXCEPTION 'Stock cannot be negative';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_check_stock
BEFORE UPDATE OF stock ON Products
FOR EACH ROW
EXECUTE FUNCTION check_product_stock();
--53
ALTER TABLE Products
ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

CREATE OR REPLACE FUNCTION update_product_timestamp()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_update_timestamp
BEFORE UPDATE ON Products
FOR EACH ROW
EXECUTE FUNCTION update_product_timestamp();


--54
CREATE TABLE Product_Price_Audit (
    audit_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT,
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
--55
CREATE OR REPLACE FUNCTION record_price_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Product_Price_Audit
        (product_id, old_price, new_price)
    VALUES
        (OLD.product_id, OLD.price, NEW.price);

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_price_audit
AFTER UPDATE OF price ON Products
FOR EACH ROW
WHEN (OLD.price IS DISTINCT FROM NEW.price)
EXECUTE FUNCTION record_price_change();

-- Check current stock
SELECT * FROM Products WHERE product_id = 104;

-- Insert a test order item
INSERT INTO Order_Items
(item_id, order_id, product_id, quantity, unit_price)
VALUES
(16, 1001, 104, 2, 1000);

-- Check updated stock
SELECT * FROM Products WHERE product_id = 104;

UPDATE Products
SET price = price + 100
WHERE product_id = 104;

SELECT product_id, updated_at
FROM Products
WHERE product_id = 104;

SELECT * FROM Product_Price_Audit;
--Task 10

--56
SELECT
    c.customer_id,
    c.name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC
LIMIT 5;
--57
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Products p
INNER JOIN Order_Items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 1;

--58
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.stock,
        COALESCE(SUM(oi.quantity), 0) AS total_sold
    FROM Products p
    LEFT JOIN Order_Items oi
        ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, p.stock
)
SELECT *
FROM ProductSales
WHERE stock < 20
AND total_sold > (
    SELECT AVG(total_sold)
    FROM ProductSales
)
ORDER BY total_sold DESC;


--59
WITH DepartmentSalary AS (
    SELECT
        department,
        AVG(salary) AS department_avg_salary
    FROM Employees
    GROUP BY department
)
SELECT
    e.employee_id,
    e.employee_name,
    e.department,
    e.salary,
    ds.department_avg_salary
FROM Employees e
INNER JOIN DepartmentSalary ds
    ON e.department = ds.department
WHERE ds.department_avg_salary > (
    SELECT AVG(salary)
    FROM Employees
);
--60
SELECT
    c.customer_id,
    c.name,
    c.city
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.customer_id = c.customer_id
      AND o.order_date >= CURRENT_DATE - INTERVAL '90 days'
);
--61
SELECT *FROM Monthly_Revenue
ORDER BY total_revenue DESC
LIMIT 1;
--62
WITH ProductRevenue AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM Products p
    INNER JOIN Order_Items oi
        ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name
),
RankedProducts AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS revenue_rank
    FROM ProductRevenue
)
SELECT *
FROM RankedProducts
WHERE revenue_rank = 2;
--63
WITH CustomerSales AS (
    SELECT
        c.customer_id,
        c.name,
        COUNT(DISTINCT o.order_id) AS total_orders,
        COALESCE(
            SUM(oi.quantity * oi.unit_price), 0
        ) AS total_spending
    FROM Customers c
    LEFT JOIN Orders o
        ON c.customer_id = o.customer_id
    LEFT JOIN Order_Items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.name
)
SELECT
    customer_id,
    name,
    total_orders,
    total_spending,
    DENSE_RANK() OVER (
        ORDER BY total_spending DESC
    ) AS spending_rank
FROM CustomerSales
ORDER BY spending_rank, customer_id;

--Task 11
--64
WITH SalaryRank AS (
    SELECT
        employee_id,
        employee_name,
        department,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM Employees
)
SELECT
    employee_id,
    employee_name,
    department,
    salary
FROM SalaryRank
WHERE salary_rank = 3;

--65
WITH CustomerMonths AS (
    SELECT DISTINCT
        customer_id,
        DATE_TRUNC('month', order_date)::DATE AS order_month
    FROM Orders
),
MonthGroups AS (
    SELECT
        customer_id,
        order_month,
        LAG(order_month, 1) OVER (
            PARTITION BY customer_id
            ORDER BY order_month
        ) AS previous_month,
        LAG(order_month, 2) OVER (
            PARTITION BY customer_id
            ORDER BY order_month
        ) AS two_months_before
    FROM CustomerMonths
)
SELECT DISTINCT
    c.customer_id,
    c.name
FROM MonthGroups mg
JOIN Customers c
    ON mg.customer_id = c.customer_id
WHERE mg.previous_month =
      mg.order_month - INTERVAL '1 month'
  AND mg.two_months_before =
      mg.order_month - INTERVAL '2 months';
--66
SELECT
    email,
    COUNT(*) AS duplicate_count
FROM Customers
GROUP BY email
HAVING COUNT(*) > 1;

--67
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(oi.quantity) AS total_quantity_sold
    FROM Products p
    JOIN Order_Items oi
        ON p.product_id = oi.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),
ProductRank AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY total_quantity_sold DESC
        ) AS sales_rank
    FROM ProductSales
)
SELECT
    product_id,
    product_name,
    category,
    total_quantity_sold
FROM ProductRank
WHERE sales_rank = 1;
--68
BEGIN;

UPDATE Products
SET price = price + 100
WHERE product_id = 104;

COMMIT;


BEGIN;

UPDATE Products
SET price = price + 500
WHERE product_id = 104;

ROLLBACK;


--69
--70
--71
--72
--73














