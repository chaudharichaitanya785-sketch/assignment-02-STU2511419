## Anomaly Analysis

### 1. Insert Anomaly
In the current flat table, it is not possible to insert a new product unless an order exists.

Example:
Columns: product_id, product_name, category, unit_price  
If the company wants to add a new product (e.g., a new SKU), there is no way to store it without creating a fake order_id.

This is because product data is tightly coupled with order data in every row.

---

### 2. Update Anomaly
Customer and sales representative details are repeated across multiple rows.

Example:
Rows where customer_id = same (e.g., rows 1 and 2)  
Columns: customer_name, customer_email, customer_city  

If a customer changes their city or email, it must be updated in multiple rows. Missing even one row leads to inconsistent data.

---

### 3. Delete Anomaly
Deleting an order may result in loss of important data.

Example:
If a product appears in only one order and that row is deleted, then:
Columns lost: product_id, product_name, category  

Similarly, deleting the only order of a customer removes all their information.

---

## Normalization Justification

The argument that keeping everything in one table is simpler is understandable from a short-term perspective, but it creates serious long-term data integrity and scalability issues.

In the given dataset, customer details such as name, email, and city are repeated across multiple rows for every order. This redundancy leads directly to update anomalies — for example, if a customer changes their email, it must be updated in every row where they appear. Missing even one update results in inconsistent and unreliable data.

Similarly, product information is duplicated for every order containing that product. This increases storage unnecessarily and creates risks of inconsistency if product details change.

Insert anomalies also highlight the weakness of the flat structure. The company cannot add a new product or sales representative without linking them to an order, which is logically incorrect. Data entities should exist independently of transactions.

Delete anomalies are even more critical. If a row representing the only order of a customer or product is deleted, all associated information is lost. This leads to unintended data loss.

By normalizing the schema to Third Normal Form (3NF), we separate entities such as Customers, Products, Orders, and Sales Representatives into distinct tables. This eliminates redundancy, ensures consistency, and allows independent data management.

Therefore, normalization is not over-engineering — it is essential for maintaining accurate, scalable, and reliable data systems.