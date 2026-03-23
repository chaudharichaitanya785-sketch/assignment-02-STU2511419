## Architecture Recommendation

For a fast-growing food delivery startup managing diverse data types—GPS logs, text reviews, transactions, and images—I recommend a **Data Lakehouse** architecture. This approach combines the cost-effective, flexible storage of a Data Lake with the performance and ACID transactions of a Data Warehouse.

### 3 Specific Reasons for This Choice:

1.  **Support for Unstructured and Multimedia Data:** Unlike a traditional Data Warehouse, a Lakehouse can natively store and manage restaurant menu images and customer text reviews. This is critical for training machine learning models (e.g., image recognition for menus or sentiment analysis for reviews) directly on the storage layer without moving data.
2.  **High-Velocity Streaming Data (GPS Logs):** GPS location logs generate massive volumes of real-time data. A Data Lakehouse, using table formats like Apache Iceberg or Delta Lake, can handle high-frequency append operations and real-time streaming ingestion more efficiently than a structured-only warehouse, allowing for live driver tracking and ETAs.
3.  **Unified Governance and ACID Transactions:** By implementing a Lakehouse, the startup ensures that financial payment transactions remain consistent (via ACID compliance) while living alongside analytical data. This "single source of truth" eliminates data silos between the operations team (tracking GPS) and the finance team (tracking payments), reducing data duplication costs as the company scales.