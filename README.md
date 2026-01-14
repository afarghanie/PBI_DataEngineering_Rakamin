```md
# Data Warehouse ETL Project (SQL Server & Talend)

## Project Overview
This project demonstrates the design and implementation of an end-to-end **Data Warehouse (DWH)** using a **star schema** and an **ETL pipeline** built with **Talend**. The pipeline integrates transactional data from multiple sources into dimension and fact tables while enforcing **referential integrity** and **data quality rules**. This project is a final asignment for Project Based Internship Data Engineer by Rakamin.

The project simulates a real-world data engineering workflow, from data extraction to analytical-ready data storage.

---

## Tech Stack
- **Database**: SQL Server (Azure SQL Edge via Docker)
- **ETL Tool**: Talend Open Studio 8
- **Language**: SQL (T-SQL)
- **Containerization**: Docker

---

## Data Warehouse Design
The Data Warehouse is designed using a **star schema** consisting of:

### Dimension Tables
- **DimCustomer** – customer master data
- **DimAccount** – account information linked to customers
- **DimBranch** – branch metadata

### Fact Table
- **FactTransaction** – transactional data containing measurable metrics

Foreign key constraints are applied to ensure **referential integrity** between fact and dimension tables.

---

## ETL Pipeline
The ETL process is implemented using Talend and follows best practices for data warehousing:

### Key ETL Steps
- **Extraction**
  - Data sourced from CSV files and restored databases
- **Transformation**
  - Data cleansing and normalization using `tMap`
  - Date parsing and data type standardization
- **Integration**
  - Merging multiple data sources using `tUnite`
- **Deduplication**
  - Removing duplicate records using `tUniqRow`
- **Fact Loading Strategy**
  - Dimension lookup (INNER JOIN) applied before loading fact data
  - Ensures fact records are only inserted when related dimension records exist
  - Prevents foreign key violations

---

## Stored Procedures
Stored procedures are created to support analytical and reporting use cases, including:

- Transaction summary per account
- Daily transaction aggregation
- Customer-level transaction analysis
- Parameterized queries for date-range analysis

These procedures provide an abstraction layer for querying the Data Warehouse without direct access to base tables.

---

## Data Validation
Basic validation queries are included to verify:
- Row counts after ETL execution
- Referential integrity between fact and dimension tables
- Aggregated transaction metrics

---

## Project Structure
```

data-warehouse-etl-project/
│
├── README.md
├── diagrams/
│   └── dwh_star_schema.png
│
├── sql/
│   ├── create_tables.sql
│   ├── stored_procedures.sql
│   └── validation_queries.sql
│
├── talend/
│   ├── ETL_DimCustomer.png
│   ├── ETL_DimAccount.png
│   └── ETL_FactTransaction.png
│
└── docs/
└── project_overview.pdf

```

---

## Key Learnings
- Dimensional modeling using star schema
- End-to-end ETL pipeline design
- Handling foreign key constraints in fact tables
- Data deduplication and data quality enforcement
- Separation of ETL logic and analytical querying

---

## Future Improvements
- Incremental loading strategy
- Surrogate key implementation
- Slowly Changing Dimensions (SCD Type 1 / Type 2)
- Integration with BI tools (e.g., Metabase)

---

## Author
**Alavie Iftikar Farghanie**  
Data Engineering Enthusiast
```

---


