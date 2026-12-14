# 📊 E-Commerce Customer Churn & Retention Analysis

An end-to-end Data Analytics project analyzing customer behavior, churn drivers, and retention opportunities across **5,630 e-commerce customers** using **Excel, MySQL, Python, and Power BI**.

---

## 🎯 Business Objective

Customer churn directly impacts recurring revenue and acquisition costs. The goal of this project is to:

1. Clean and standardize raw customer transaction and engagement data.
2. Identify key factors driving customer churn (complaints, tenure, product category, city tier, and cashback).
3. Build an interactive executive dashboard and provide actionable retention recommendations for high-risk active customers.

---

## 🛠️ Tech Stack & Workflow

- **Microsoft Excel:** Data auditing, standardizing duplicate category labels (`CC`/`Credit Card`, `COD`/`Cash on Delivery`, `Phone`/`Mobile Phone`), median imputation for missing values, and schema formatting.
- **MySQL:** Relational database schema design, CSV ingestion, and SQL business analysis using aggregate functions and segmentation.
- **Python (Pandas, Matplotlib):** Exploratory Data Analysis (EDA) and visual storytelling across key churn drivers.
- **Power BI Desktop:** Interactive dashboard with custom DAX measures (`Total Customers`, `Churned Customer`, `Churn Rate %`, `Avg Cashback`), KPI cards, visual breakdowns, and payment mode slicers.

---

## 🔍 Key Insights Discovered

- **Overall Churn Rate:** Out of **5,630** customers, **948** churned (**16.84%** churn rate).
- **Complaints Are the #1 Driver:** Customers who raised a complaint churned at **31.67%**, nearly **3x higher** than those without complaints (**10.93%**).
- **Category Risk:** **Mobile Phone** buyers show the highest churn (**27.40%**), whereas **Grocery** customers are the most loyal (**4.88%** churn).
- **Geographic Gap:** **Tier 3** cities experience higher churn (**21.37%**) compared to **Tier 1** cities (**14.51%**).
- **Cashback Impact:** Retained customers received higher average cashback (**$180.64**) compared to churned customers (**$160.37**).

---

## 📊 Power BI Interactive Dashboard

![Power BI Dashboard](powerbi/powerbi_dashboard.png)

---

## 📈 Exploratory Data Analysis (Python Visualizations)

|                 Churn by Customer Complaint                 |                 Churn by Product Category                 |
| :---------------------------------------------------------: | :-------------------------------------------------------: |
| ![Churn by Complaint](python_eda/01_churn_by_complaint.png) | ![Churn by Category](python_eda/02_churn_by_category.png) |

|                     Churn by City Tier                      |                       Average Cashback Comparison                        |
| :---------------------------------------------------------: | :----------------------------------------------------------------------: |
| ![Churn by City Tier](python_eda/03_churn_by_city_tier.png) | ![Average Cashback](python_eda/04_average_cashback_retained_churned.png) |

---

## 📁 Repository Structure

```text
├── data/
│   ├── E Commerce Dataset.xlsx          # Raw dataset
│   ├── ecommerce_churn_cleaned.csv      # Cleaned & standardized dataset
│   └── ecommerce_churn_cleaned.xlsx     # Cleaned Excel workbook
├── sql/
│   ├── 01_schema_setup.sql              # MySQL database & table creation
│   └── 02_business_insights.sql         # Business analysis SQL queries
├── python_eda/
│   ├── step1_check_data.py              # Data validation script
│   ├── chart1_complaint.py              # Churn by complaint script
│   ├── chart2_category.py               # Churn by product category script
│   ├── chart3_city_tier.py              # Churn by city tier script
│   ├── chart4_cashback.py               # Average cashback comparison script
│   └── *.png                            # Generated EDA visualizations
├── powerbi/
│   ├── ecommerce_churn_dashboard.pbix   # Power BI Desktop dashboard file
│   └── powerbi_dashboard.png            # Dashboard preview screenshot
└── README.md



```
