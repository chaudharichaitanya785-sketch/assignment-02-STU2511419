## Storage Systems

The system uses a combination of relational, NoSQL, and analytical storage systems to meet different needs. MySQL is used as the primary OLTP database for handling transactional data such as orders, customers, and sales. It ensures strong consistency and supports structured data efficiently.

MongoDB is used for handling flexible and semi-structured data such as product catalogs, where different categories have different attributes. This allows scalability and schema flexibility.

A data warehouse (such as a star schema design) is used for analytical processing. It stores cleaned and transformed data optimized for reporting and business intelligence queries.

For AI-related tasks, a vector database is used to store embeddings. This allows semantic search and similarity-based retrieval, which is essential for modern AI features.

## OLTP vs OLAP Boundary

The OLTP system includes MySQL and MongoDB, where real-time transactional operations occur, such as order placement and product updates. These systems are optimized for fast inserts and updates.

The OLAP system begins after the ETL process, where data is extracted, cleaned, and loaded into the data warehouse. The warehouse is used for analytical queries, reporting, and trend analysis.

Thus, the boundary lies at the ETL layer, which separates operational systems from analytical systems.

## Trade-offs

One major trade-off in this design is increased system complexity due to the use of multiple databases. While each system is optimized for its specific purpose, managing multiple systems increases maintenance effort and integration complexity.

To mitigate this, a well-defined data pipeline and clear data ownership rules are necessary. Using orchestration tools and automation can also help reduce operational overhead. Proper documentation and monitoring ensure that the system remains reliable and scalable.
