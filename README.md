# 🛒 E-Commerce Sales Analysis
 
## 📌 Project Overview

This project focuses on analyzing e-commerce sales data to understand overall business performance, customer purchasing behavior, product performance, regional sales, payment preferences, and order status.

The project was completed using **Python, MySQL, and Power BI**, covering the complete data analytics workflow from data preparation and analysis to visualization and business insights.

The main objective of this project is to transform raw e-commerce data into meaningful insights that can help businesses make better data-driven decisions.

---

## Business Problem

An E-Commerce business generates large volumes of sales and customer data, but without proper analysis, it becomes difficult to understand business performance and identify opportunities for improvement.

The business needs answers to the following questions:

- Which product categories and products generate the highest revenue?
- Which states and cities contribute most to overall sales?
- What are the purchasing patterns of different customer age groups?
- Which payment methods are most commonly used?
- What percentage of orders are completed, cancelled, or returned?
- How do sales performance and customer purchasing trends change over time?
- Where can the business improve sales and customer experience?

**Business Objective:** Transform raw e-commerce data into meaningful business insights to improve sales performance, understand customer behavior, and support strategic decision-making.

---

## 🛠️ Tools & Technologies Used

### 🐍 Python
Used for:

- Data cleaning
- Data manipulation
- Exploratory Data Analysis (EDA)

### 🗄️ MySQL
Used to perform business analysis using SQL queries.

- Sales KPIs, AOV and monthly trends
- Category, product, state and city performance
- Top customers and age-group analysis
- Payment methods and order status
- High-revenue, low-volume products

**SQL concepts used:** SELECT, ORDER BY, LIMIT, GROUP BY, HAVING, aggregates, CASE, subqueries, DATE_FORMAT

----

### 📊 Power BI
Used to create an interactive dashboard containing:

- KPI Cards
- Line Charts
- Bar Charts
- Donut Charts
- Slicers
- Interactive Filters

## 📈 Power BI Dashboard

The Power BI dashboard provides a one-page interactive overview of e-commerce business performance.

## 📊 Key Performance Indicators

The dashboard tracks the following important KPIs:

- 💰 **Total Sales**
- 🛒 **Total Orders**
- 👥 **Total Customers**
- 📦 **Total Units Sold**
- 💳 **Average Order Value (AOV)**

### Dashboard Visuals

- 📈 Monthly Net Sales Trend
- 📊 Sales by Category
- 🏆 Total Orders by Gender
- 🗺️ Top 10 States by Sales
- 🍩 Order Status Distribution
- 💳 Orders by Payment Method

## Key Insights

1. **Overall:** ₹1.43 Crore (₹14.35M) net sales from 5,000 orders and 1,180 customers; AOV ₹2,870.       About 93% of customers ordered more than once.
2. **Categories:** Electronics (~22%) and Fashion (~21%) lead, followed by Home & Kitchen. Stationery is under 2%.
3. **Regions:** Karnataka, Maharashtra and Andhra Pradesh each contribute ~13.5% (about 41%    combined).
4. **Payments:** UPI leads with ~37% of sales; UPI, credit and debit cards together make up ~81%.
5. **Order status:** 12.6% of orders were cancelled (6.7%) or returned (5.9%), about ₹1.75M of reported sales. Completed orders bring in ₹12.60M.
6. **Trends:** October peaked (~₹1.34M); November fell ~25% before recovering in December.

 ## Repository Structure

```
├── README.md
├── Ecommerce_Sales.ipynb                  # Cleaning + load to MySQL
├── Ecommerce_Sales.sql                    # SQL queries
├── ecommerce_sales_analysis_dataset.csv   # Raw data
├── ecommerce_cleaned.csv                  # Cleaned data
├── Ecommerce_Sales_Dashboard.pbix         # Power BI Dashboard
└── dashboard.png                          # Dashboard screenshot

```
## 🔄 Project Workflow

```text
Raw Dataset
     ↓
Data Cleaning using Python
     ↓
Exploratory Data Analysis
     ↓
SQL Business Analysis
     ↓
KPI Calculation
     ↓
Power BI Dashboard
     ↓
Business Insights



