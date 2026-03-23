-- DIMENSION TABLES

CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    month INT,
    year INT,
    month_name VARCHAR(20)
);

CREATE TABLE dim_store (
    store_id VARCHAR(10) PRIMARY KEY,
    store_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE dim_product (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

-- FACT TABLE

CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY,
    date_id INT,
    store_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- INSERT CLEANED DIMENSION DATA

INSERT INTO dim_date VALUES
(1,'2024-01-01',1,2024,'January'),
(2,'2024-01-02',1,2024,'January'),
(3,'2024-02-01',2,2024,'February'),
(4,'2024-02-02',2,2024,'February'),
(5,'2024-03-01',3,2024,'March');

INSERT INTO dim_store VALUES
('S001','Mumbai Store','Mumbai'),
('S002','Delhi Store','Delhi'),
('S003','Pune Store','Pune');

INSERT INTO dim_product VALUES
('P001','Laptop','Electronics'),
('P002','T-Shirt','Clothing'),
('P003','Milk','Groceries');

-- INSERT CLEANED FACT DATA (10 rows)

INSERT INTO fact_sales VALUES
(1,1,'S001','P001',1,60000),
(2,1,'S002','P002',2,2000),
(3,2,'S001','P003',5,300),
(4,2,'S003','P001',1,60000),
(5,3,'S002','P002',3,3000),
(6,3,'S001','P003',10,600),
(7,4,'S003','P001',2,120000),
(8,4,'S002','P003',8,480),
(9,5,'S001','P002',4,4000),
(10,5,'S003','P003',6,360);