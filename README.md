# 🛒 E-Commerce Sales & Logistics Analytics Pipeline

## 📌 Project Overview
This project demonstrates an end-to-end data analytics pipeline for an e-commerce dataset. The goal is to analyze sales performance, customer purchasing behavior, and logistics efficiency to provide actionable business insights.

The data was extracted, cleaned using **Python**, loaded into a **MySQL** relational database, and visualized using **Power BI** to create an interactive executive dashboard.

## 🛠️ Tech Stack & Tools
- **Data Manipulation & Cleaning:** Python (Pandas, Seaborn, SQLAlchemy)
- **Database Management & Analysis:** MySQL (Localhost)
- **Data Visualization:** Power BI Desktop
- **Dataset:** E-Commerce Sales Analytics 5000 (Kaggle)

## 🏗️ Data Pipeline Architecture
1. **Data Cleaning (Python):** Handled missing values, standardized data types (e.g., dates and currency), and exported the clean dataset.
2. **Database Migration (MySQL):** Solved `secure-file-priv` import limitations by utilizing Python's `sqlalchemy` engine to load data directly into the `portfolio_ecommerce` database.
3. **Exploratory SQL Analysis:** Crafted advanced SQL queries to calculate KPIs, Month-over-Month (MoM) growth, and RFM (Recency, Frequency, Monetary) customer segmentation.
4. **Interactive Dashboard (Power BI):** Connected Power BI directly to the MySQL database via standard connectors to build a dark-mode executive dashboard.

---

# 🛒 E-Commerce Sales & Logistics Analytics Pipeline

## 📌 Project Overview
This project demonstrates an end-to-end data analytics pipeline for an e-commerce dataset. The goal is to analyze sales performance, customer purchasing behavior, and logistics efficiency to provide actionable business insights.

The data was extracted, cleaned using **Python**, loaded into a **MySQL** relational database, and visualized using **Power BI** to create an interactive executive dashboard.

## 🛠️ Tech Stack & Tools
- **Data Manipulation & Cleaning:** Python (Pandas, Seaborn, SQLAlchemy)
- **Database Management & Analysis:** MySQL (Localhost)
- **Data Visualization:** Power BI Desktop
- **Dataset:** E-Commerce Sales Analytics 5000 (Kaggle)

## 🏗️ Data Pipeline Architecture
1. **Data Cleaning (Python):** Handled missing values, standardized data types (e.g., dates and currency), and exported the clean dataset.
2. **Database Migration (MySQL):** Solved `secure-file-priv` import limitations by utilizing Python's `sqlalchemy` engine to load data directly into the `portfolio_ecommerce` database.
3. **Exploratory SQL Analysis:** Crafted advanced SQL queries to calculate KPIs, Month-over-Month (MoM) growth, and RFM (Recency, Frequency, Monetary) customer segmentation.
4. **Interactive Dashboard (Power BI):** Connected Power BI directly to the MySQL database via standard connectors to build a dark-mode executive dashboard.

---

## 📊 Dashboard Previews & Business Insights

### 1. Executive Overview
![Executive Overview](https://i.ibb.co.com/zhzs90zf/dashboard-overview.jpg)

**Key Insights:**
- Total Revenue achieved **$5.11M** across 5,000 total orders.
- The Average Order Value (AOV) stands firmly at **$1.02K**, indicating high-value transactions across the board.

### 2. Product & Regional Performance
![Product & Regional Performance](https://i.ibb.co.com/HTwk0nqZ/product-regional.png)

**Key Insights & Recommendations:**
- 🏆 **Top Performing Categories:** The **Electronics** category leads total sales significantly, followed by Clothing and Home goods. Marketing efforts should capitalize on these high-converting products.
- 🌍 **Regional Distribution:** Revenue is relatively balanced across regions, but the **West** region slightly outperforms the others with $1.34M in revenue. 
- 📉 **Discount Strategy Analysis:** The scatter plot (Discount vs. Total Revenue) reveals that simply applying larger discounts does *not* linearly correlate with higher revenue per transaction. **Actionable Recommendation:** Revise the promotional strategy to avoid over-discounting, focusing instead on targeted bundles for lower-performing categories like Beauty.

### 3. Customer & Logistics Insights
![Customer Insights](https://i.ibb.co.com/6795gkVs/customer-insights.png)

**Key Insights & Recommendations:**
- ⚠️ **Logistics Bottleneck:** Customer satisfaction (Average Rating) experiences a sharp decline, dropping below 3.0 when delivery time exceeds **7 days**. 
- **Actionable Recommendation:** The company must prioritize optimizing supply chain and last-mile delivery operations, especially for the furthest regions, to maintain brand reputation and customer retention.

---

## 📂 Repository Structure
Provide a brief guide on how to navigate this repository.
- `/scripts`: Contains Python scripts for initial data cleaning and EDA.
- `/sql`: Contains `.sql` files for database creation and advanced analytical queries.
- `/dashboard`: Contains the `.pbix` file. (Note: Must have Power BI Desktop installed to view interactively).
- `/data`: Sample datasets (cleaned).

## 🚀 How to Run Locally
1. Clone this repository.
2. Run the MySQL service on localhost and execute `sql/01_schema_setup.sql`.
3. Open `Ecommerce_Overview.pbix` in Power BI Desktop.
4. Go to *Transform Data > Data Source Settings* and change the MySQL credentials to match your local server.

---
*Created by [Nova Putra] - Open for Data Analyst opportunities on Upwork!*

## 📂 Repository Structure
Provide a brief guide on how to navigate this repository.
- `/scripts`: Contains Python scripts for initial data cleaning and EDA.
- `/sql`: Contains `.sql` files for database creation and advanced analytical queries.
- `/dashboard`: Contains the `.pbix` file. (Note: Must have Power BI Desktop installed to view interactively).
- `/data`: Sample datasets (cleaned).

## 🚀 How to Run Locally
1. Clone this repository.
2. Run the MySQL service on localhost and execute `sql/01_schema_setup.sql`.
3. Open `Ecommerce_Overview.pbix` in Power BI Desktop.
4. Go to *Transform Data > Data Source Settings* and change the MySQL credentials to match your local server.

---
*Created by [Nova Putra] - Open for Data Analyst opportunities on Upwork!*
