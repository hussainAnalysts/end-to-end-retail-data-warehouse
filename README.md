# End-to-End Retail Data Warehouse

## Project Overview

This project delivers a production‑grade retail data warehouse built on PostgreSQL, integrating CRM and ERP data sources using a modern **Bronze–Silver–Gold (Medallion) architecture**. The objective is to transform raw operational data into analytics‑ready dimensional models that support scalable reporting, business intelligence, and advanced analysis.

The warehouse is designed with data quality, traceability, and extensibility in mind, following industry best practices in data engineering and dimensional modeling.

## Business Context

The dataset represents a Brazilian e‑commerce operation covering customers, orders, products, sellers, payments, reviews, and geolocation data. The solution enables insights across customer behavior, product performance, seller activity, and order lifecycle efficiency.

## Architecture Overview

The warehouse follows a layered architecture:

### Bronze Layer – Raw Ingestion

* Purpose: Preserve source‑system fidelity
* Contains raw CRM and ERP tables loaded directly from CSV files
* Minimal transformation applied (schema creation and ingestion only)
* Acts as the system of record

### Silver Layer – Cleansed & Conformed Data

* Purpose: Data standardization and quality enforcement
* Activities include:

  * Data type casting and formatting
  * Null and invalid value handling
  * Text normalization (trim, casing)
  * Business rule enforcement
  * Column derivations where required
* Includes metadata columns such as `loaded_at`

### Gold Layer – Analytics & Reporting

* Purpose: Business‑ready dimensional models
* Implements a **star schema** with:

  * Dimension tables (Customer, Product)
  * Fact table (Orders)
* Surrogate keys applied for dimensions
* Optimized for BI tools, dashboards, and ad‑hoc analytics

## Data Model

The Gold layer exposes:

* **Dim_Customer** – Customer attributes enriched with geolocation data
* **Dim_Product** – Product attributes with translated category names
* **Fact_Order** – Order‑level facts combining orders, items, payments, reviews, and seller attributes

The model ensures clear grain definition and referential integrity between facts and dimensions.

## Repository Structure

```
end-to-end-retail-data-warehouse/
│
├── Bronze layer/
│   └── DDL and ingestion scripts for raw CRM and ERP tables
│
├── Silver layer/
│   └── Data cleaning, transformation, and conformance scripts
│
├── Gold Layer/
│   └── Dimensional views, fact views, and data catalog
│
├── Data Set/
│   └── Source CSV files (CRM and ERP datasets)
│
└── Diagram charts abd docs/
    └── Architecture diagrams, star schema, and documentation
```

## Key Features

* End‑to‑end warehouse lifecycle implementation
* Medallion architecture aligned with enterprise standards
* Dimensional modeling using star schema
* Clear separation of raw, cleansed, and analytics layers
* Fully documented Gold layer with a data catalog

## Tools & Technologies

* PostgreSQL
* SQL (DDL, DML, analytical queries)
* Git & GitHub for version control
* Diagramming tools for data modeling

## Intended Audience

* Data Analysts
* Analytics Engineers
* Data Engineers
* Students and professionals building portfolio‑grade SQL projects

## Future Enhancements

* Incremental loading strategies
* Data quality monitoring dashboards
* Additional dimensions (Seller, Date)
* Performance optimization and indexing strategy

---

This project demonstrates a real‑world, enterprise‑style data warehouse implementation suitable for production and portfolio use.


## 👤 Personal Information

**Name:** Hussaini Ismail Ahmad  
**LinkedIn:** https://www.linkedin.com/in/hussaini-ismail-820020324/  
**Email:** husainmacdon@gmail.com
