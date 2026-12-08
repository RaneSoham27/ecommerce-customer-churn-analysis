# 📊 E-Commerce Customer Churn & Retention Analysis

An end-to-end Data Analytics project analyzing customer behavior, churn drivers, and retention opportunities across **5,630 e-commerce customers** using **Excel, MySQL, Python, and Power BI**.

---

## 🎯 Business Objective
Customer churn directly impacts recurring revenue and acquisition costs. The goal of this project is to:
1. Clean and standardize raw customer transaction & engagement data.
2. Identify key factors driving customer churn (complaints, tenure, product category, city tier, and cashback).
3. Provide actionable retention recommendations for high-risk active customers.

---

## 🛠️ Tech Stack & Workflow
* **Microsoft Excel:** Data auditing, standardizing duplicate category labels (`CC`/`Credit Card`, `COD`/`Cash on Delivery`, `Phone`/`Mobile Phone`), median imputation for missing values, and schema formatting.
* **MySQL:** Database schema design, CSV ingestion, and SQL business analysis using aggregate functions and segmentation.
* **Python (Pandas, Matplotlib, Seaborn):** Exploratory Data Analysis (EDA) and correlation visualization *(In Progress)*.
* **Power BI:** Interactive executive dashboard with DAX KPIs *(Planned)*.

---

## 🔍 Key Insights Discovered (Phase 1 & 2)
* **Overall Churn Rate:** Out of **5,630** customers, **948** churned (**16.84%** churn rate).
* **Complaints Are the #1 Driver:** Customers who raised a complaint churned at **31.67%**, nearly **3x higher** than those without complaints (**10.93%**).
* **Category Risk:** **Mobile Phone** buyers show the highest churn (**27.40%**), whereas **Grocery** customers are the most loyal (**4.88%** churn).
* **Geographic Gap:** **Tier 3** cities experience higher churn (**21.37%**) compared to **Tier 1** cities (**14.51%**).
* **Cashback Impact:** Retained customers received higher average cashback (**$180.64**) compared to churned customers (**$160.37**).

---

## 📁 Repository Structure
```text
├── data/
│   ├── E Commerce Dataset.xlsx       # Raw dataset
│   └── ecommerce_churn_cleaned.csv   # Cleaned & standardized dataset
├── sql/
│   ├── 01_schema_setup.sql           # MySQL database & table creation
│   └── 02_business_insights.sql      # Business analysis SQL queries
└── README.md