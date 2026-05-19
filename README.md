# E-Commerce Data Engineering & Sales Analytics Pipeline
An end-to-end data analytics project simulating a production-level workflow: raw data generation and cleaning in Python, relational database storage and advanced business querying in MySQL, and interactive visualization in Power BI.

## 📊 Dashboard Preview
![E-Commerce Dashboard](dashboard_screenshot.png)

## 🛠️ Tech Stack & Skills Demonstrated
* **Python (Pandas, NumPy):** Synthetic data generation, handling missing data, data type casting, and feature engineering.
* **MySQL:** Relational database design, table architecture, data aggregation, conditional logical operators (`CASE WHEN`), and business metrics calculation.
* **Power BI:** Data modeling, DAX measure creation (`SUM`, `COUNT`, `DIVIDE`), interactive report layout, and dynamic slicers.

## 🚀 Project Workflow

### 1. Data Generation & Cleaning (Python)
* Programmatically generated a dataset of 5,000+ transaction records simulating raw e-commerce metrics over 2 years.
* Simulated realistic data entry errors, including negative price inputs, zero-quantity orders, and missing discount variables.
* Built a cleaning script to impute missing fields, correct structural anomalies, and calculate a custom engineered `SalesAmount` column.

### 2. Database Analysis (MySQL)
* Migrated the cleaned dataset into a locally-hosted MySQL database server.
* Executed advanced analytical queries directly within MySQL Workbench to determine critical business metrics:
  * **Monthly Revenue Trends** to map time-series growth patterns.
  * **Customer Lifetime Value (LTV)** to segment VIP customers.
  * **Average Order Value (AOV) by City** to pinpoint high-value geographic demographics.

### 3. Business Intelligence (Power BI)
* Imported data into Power BI Desktop to build an executive-level interactive sales dashboard.
* Authored explicit DAX measures for core KPIs to optimize visual rendering speeds.
* Implemented interactive slicers by Year and Payment Method to support exploratory analysis.

## 📂 File Structure
* `ecommerce_cleaning.ipynb` - Jupyter Notebook detailing the Python ETL phase.
* `analytical_queries.sql` - Raw SQL script executed in MySQL Workbench.
* `sales_dashboard.pbix` - Finished Power BI dashboard file.
