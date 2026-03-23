-- Customers Table
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

-- Products Table
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2) NOT NULL
);

-- Sales Representatives Table
CREATE TABLE sales_reps (
    sales_rep_id VARCHAR(10) PRIMARY KEY,
    sales_rep_name VARCHAR(100) NOT NULL,
    sales_rep_email VARCHAR(100) NOT NULL,
    office_address VARCHAR(200)
);

-- Orders Table
CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    sales_rep_id VARCHAR(10),
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES sales_reps(sales_rep_id)
);

-- Order Items Table
CREATE TABLE order_items (
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- INSERT SAMPLE DATA

INSERT INTO customers VALUES
('C001','Amit Sharma','amit@gmail.com','Mumbai'),
('C002','Riya Patel','riya@gmail.com','Delhi'),
('C003','Rahul Mehta','rahul@gmail.com','Mumbai'),
('C004','Sneha Jain','sneha@gmail.com','Bangalore'),
('C005','Karan Singh','karan@gmail.com','Pune');

INSERT INTO products VALUES
('P001','Laptop','Electronics',60000),
('P002','Phone','Electronics',20000),
('P003','Shoes','Fashion',3000),
('P004','Watch','Accessories',5000),
('P005','Bag','Fashion',1500);

INSERT INTO sales_reps VALUES
('S001','Raj Verma','raj@company.com','Mumbai HQ'),
('S002','Neha Kapoor','neha@company.com','Delhi Office'),
('S003','Aman Gupta','aman@company.com','Bangalore Office'),
('S004','Priya Nair','priya@company.com','Chennai Office'),
('S005','Rohit Das','rohit@company.com','Kolkata Office');

INSERT INTO orders VALUES
('O001','C001','S001','2024-01-10'),
('O002','C002','S002','2024-01-11'),
('O003','C003','S001','2024-01-12'),
('O004','C004','S003','2024-01-13'),
('O005','C005','S004','2024-01-14');

INSERT INTO order_items VALUES
('O001','P001',1),
('O002','P002',2),
('O003','P003',3),
('O004','P004',1),
('O005','P005',2);