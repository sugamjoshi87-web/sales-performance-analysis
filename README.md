# Sales Performance Analysis Using MySQL and Python

## Project Overview

This project analyzes sales data using MySQL and Python to identify business trends, evaluate product performance, and understand customer purchasing behavior.

MySQL is used for data management and SQL-based analysis, while Python (Pandas and Matplotlib) is used to process data and create visual reports.

The project explores revenue by product, category, region, monthly sales trends, customer performance, and month-over-month revenue growth.

## Project Objectives

- Analyze overall sales performance.
- Identify the highest-revenue products and categories.
- Compare sales performance across different regions.
- Analyze monthly revenue trends.
- Identify top-performing customers.
- Calculate month-over-month revenue growth.
- Create visual reports to communicate business insights.
- Practice SQL and Python techniques used in data analysis.

## Dataset Description

The dataset contains 15 sales records with the following columns:

| Column | Description |
|---|---|
| order_id | Unique order identifier |
| customer_name | Customer name |
| product | Product name |
| category | Product category |
| region | Sales region |
| quantity | Number of units sold |
| unit_price | Price per unit |
| order_date | Date of purchase |

The dataset is a sample dataset created for learning and portfolio purposes.

## Tools and Technologies

- **MySQL:** Database management and SQL analysis.
- **MySQL Workbench:** Database management and CSV import.
- **Visual Studio Code:** SQL and Python development.
- **SQLTools:** MySQL connection and query execution.
- **Python:** Data processing and analysis.
- **Pandas:** Data manipulation and analysis.
- **Matplotlib:** Data visualization.
- **MySQL Connector:** Connecting Python to MySQL.
- **Git and GitHub:** Version control and project sharing.

## SQL Concepts Used

- SELECT and WHERE
- Aggregate Functions (SUM, AVG, COUNT, MIN, MAX)
- GROUP BY and ORDER BY
- LIMIT
- Common Table Expressions (CTEs)
- Window Functions
- RANK() and DENSE_RANK()
- LAG()
- Date Functions
- Data Verification

## Python Concepts Used

- MySQL database connection
- Reading SQL data using Pandas
- DataFrame manipulation
- Date conversion
- Calculating revenue
- Grouping and aggregation
- Data visualization using Matplotlib

## Business Analysis and Key Findings

### 1. Overall Sales Performance

- Total Orders: 15
- Total Units Sold: 41
- Total Revenue: NPR 462,500
- Average Order Value: NPR 30,833.33

### 2. Revenue by Category

- Electronics: NPR 337,500
- Furniture: NPR 125,000

Electronics generated approximately 73% of total revenue.

### 3. Revenue by Product

- Laptop: NPR 240,000
- Monitor: NPR 60,000
- Desk: NPR 54,000
- Table: NPR 36,000
- Chair: NPR 35,000
- Keyboard: NPR 17,500
- Mouse: NPR 11,000
- Headphone: NPR 9,000

Laptop was the highest-revenue product.

### 4. Regional Sales Performance

- Kathmandu: NPR 351,000
- Lalitpur: NPR 60,000
- Pokhara: NPR 51,500

Kathmandu generated the highest revenue.

### 5. Monthly Sales Performance

- January: NPR 180,000
- February: NPR 64,000
- March: NPR 107,000
- April: NPR 56,000
- May: NPR 55,500

January recorded the highest monthly revenue.

### 6. Top Customers

- Ram: NPR 204,000
- Gita: NPR 97,500
- Shyam: NPR 72,000
- Sita: NPR 53,000
- Hari: NPR 36,000

Ram was the highest-revenue customer.

### 7. Month-over-Month Revenue Growth

- February: -64.44%
- March: +67.19%
- April: -47.66%
- May: -0.89%

March showed the strongest monthly recovery.

### 8. Highest-Revenue Product in Each Category

- Electronics: Laptop — NPR 240,000
- Furniture: Desk — NPR 54,000

## Data Visualizations

The project includes the following visual reports:

1. Revenue by Product — Bar Chart
2. Revenue by Category — Pie Chart
3. Monthly Revenue Trend — Line Chart
4. Revenue by Region — Horizontal Bar Chart
5. Sales Performance Dashboard — Combined Dashboard

All generated charts are saved in the `reports/` directory.

## Project Structure

```text
sales-performance-analysis/
│
├── data/
│   └── sales_data.csv
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_table.sql
│   ├── 03_data_verification.sql
│   └── 04_sales_analysis.sql
│
├── python/
│   └── sales.analysis.py
│
├── reports/
│   ├── revenue_by_product.png
│   ├── revenue_by_category.png
│   ├── monthly_revenue_trend.png
│   ├── revenue_by_region.png
│   └── sales_performance_dashboard.png
│
├── requirements.txt
└── README.md
```

## How to Run This Project

### 1. Clone the Repository

```bash
git clone https://github.com/sugamjoshi87-web/sales-performance-analysis.git
```

### 2. Install Python Dependencies

```bash
pip install -r requirements.txt
```

### 3. Set Up MySQL

- Start MySQL Server.
- Connect using MySQL Workbench or SQLTools.
- Execute `01_create_database.sql`.
- Execute `02_create_table.sql`.
- Import `data/sales_data.csv` into the `sales_analysis` table using MySQL Workbench's Table Data Import Wizard.
- Execute `03_data_verification.sql`.
- Execute `04_sales_analysis.sql`.

The project uses the database name `learning_db`.

### 4. Configure MySQL Connection

Update the database connection settings in the Python script according to your local MySQL configuration. Do not publish your database password.

### 5. Run Python Analysis

```bash
python python/sales.analysis.py
```

The generated visualizations will be saved in the `reports/` directory.

## Learning Outcomes

Through this project, I practiced:

- Managing databases and tables using MySQL.
- Importing and verifying CSV data.
- Writing SQL queries for business analysis.
- Applying aggregate functions and grouping.
- Using CTEs and window functions.
- Connecting Python to MySQL.
- Manipulating data using Pandas.
- Creating visualizations using Matplotlib.
- Converting raw sales records into meaningful business insights.

## Author

**Sugam Joshi**

Computer Engineering Student | Aspiring Data Analyst

- GitHub: [sugamjoshi87-web](https://github.com/sugamjoshi87-web)
- LinkedIn: [Sugam Joshi](https://linkedin.com/in/sugam-joshi)

---

*This project was developed as part of my journey in learning SQL, Python, and Data Analytics.*