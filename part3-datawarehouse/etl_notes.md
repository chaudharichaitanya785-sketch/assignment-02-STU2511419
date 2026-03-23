## ETL Decisions

### Decision 1 — Standardizing Date Formats
Problem:  
The raw dataset contained inconsistent date formats such as DD-MM-YYYY, MM/DD/YYYY, and text-based dates. This made it difficult to perform time-based analysis.

Resolution:  
All dates were converted into a standard ISO format (YYYY-MM-DD) during the transformation phase. Additionally, a separate date dimension table (dim_date) was created with attributes like month, year, and month name to support analytical queries efficiently.

---

### Decision 2 — Handling NULL Values
Problem:  
Some records had NULL values in important fields such as quantity and total_amount, which could distort analytical results.

Resolution:  
Records with missing critical values were either:
- Replaced using logical defaults (e.g., quantity = 0 where appropriate), or
- Removed if the data was incomplete and unreliable

This ensured accuracy in the fact table.

---

### Decision 3 — Fixing Inconsistent Category Casing
Problem:  
Product categories in the raw data appeared in inconsistent formats such as "electronics", "ELECTRONICS", and "Electronics".

Resolution:  
All category values were standardized to proper case (e.g., "Electronics", "Clothing", "Groceries") before loading into the dim_product table. This ensures correct grouping and aggregation during reporting.

---