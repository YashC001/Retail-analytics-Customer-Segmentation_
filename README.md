# Retail Customer Segmentation Analysis

A customer analytics project built using **Python (Pandas), MySQL, SQL, and Power BI**. This project explores customer spending patterns, purchasing behaviour, payment preferences, and customer segments in a retail business.

**Author:** Yash Choudhary  
**Tools:** Python (Pandas), MySQL, SQL, Power BI

🌐 **Live Project Website:** [View Interactive Project](https://stunning-toffee-10b24f.netlify.app/)

📊 **Dataset Source:** [Online Retail Customer Classification Dataset – Kaggle](https://www.kaggle.com/datasets/rohit8527kmr7518/online-retail-customer-classification-dataset)

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Business Problem](#2-business-problem)
3. [Dataset](#3-dataset)
4. [Tools Used](#4-tools-used)
5. [Project Workflow](#5-project-workflow)
6. [SQL Analysis](#6-sql-analysis)
7. [Power BI Dashboard](#7-power-bi-dashboard)
8. [Key Findings](#8-key-findings)
9. [Business Recommendations](#9-business-recommendations)
10. [Project Limitations](#10-project-limitations)
11. [Repository Structure](#11-repository-structure)

---

## 1. Project Overview

Every retail customer has different purchasing habits. Some customers spend more, some purchase frequently, while others shop occasionally.

Understanding these patterns helps businesses make better decisions, improve customer retention, and develop more effective marketing strategies.

In this project, I analysed a dataset containing **50,000 retail customers** using Python, MySQL, SQL, and Power BI.

The project includes two interactive Power BI dashboard pages:

| Dashboard Page | Description |
|---|---|
| Customer Overview | Customer segments, age groups, regions, payment methods, and spending patterns. |
| Customer Behaviour Analysis | Purchase frequency, discount usage, returns, browsing time, and customer support interactions. |

**Important:** The dataset already contained a `customer_segment` column (High_Value, Occasional, Regular, Loyal). This project analyses the existing customer segments. No machine learning or clustering algorithm was implemented.

---

## 2. Business Problem

The objective of this project is to understand customer behaviour and answer the following business questions:

- How many customers belong to each segment?
- Which customer segments spend the most?
- Does customer spending vary by region or payment method?
- How do purchasing habits differ between customer segments?
- How frequently do customers use discounts and return products?
- What recommendations can help improve customer engagement and spending?

---

## 3. Dataset

- **Source:** [Online Retail Customer Classification Dataset – Kaggle](https://www.kaggle.com/datasets/rohit8527kmr7518/online-retail-customer-classification-dataset)
- **Total Records:** 50,000 customers.
- **Rows:** 50,000.
- **Customer ID:** Unique identifier for each customer.

### Dataset Columns

| Column | Description |
|---|---|
| `customer_id` | Unique customer ID |
| `age` | Customer age |
| `annual_income` | Annual income |
| `months_active` | Number of months the customer has been active |
| `avg_monthly_spend` | Average monthly spending |
| `purchase_frequency` | Customer purchase frequency |
| `avg_order_value` | Average value per order |
| `discount_usage_rate` | Discount usage rate |
| `return_rate` | Product return rate |
| `browsing_time_minutes` | Time spent browsing |
| `support_interactions` | Number of customer support interactions |
| `payment_method` | Card, UPI, or Wallet |
| `region` | Urban, Semi-Urban, or Rural |
| `customer_segment` | High_Value, Occasional, Regular, or Loyal |
| `age_group` | Customer age category |
| `income_category` | Customer income category |

**Note:** The dataset's currency, time periods, and rate definitions were not confirmed. Therefore, the original values are retained without assuming a currency symbol or percentage format.

---

## 4. Tools Used

| Tool | Purpose |
|---|---|
| Python (Pandas) | Loading and exploring the dataset |
| MySQL | Storing customer data in a database |
| SQL | Analysing customer segments, spending, and payment methods |
| Power BI | Creating interactive dashboards and visualisations |
| GitHub | Project documentation and version sharing |

---

## 5. Project Workflow

```text
Kaggle Dataset
      |
      v
Python (Pandas)
      |
      v
MySQL Database
      |
      v
SQL Analysis
      |
      v
Power BI Dashboard
      |
      v
Insights and Business Recommendations
```

### Implementation Steps

1. Downloaded the retail customer dataset from Kaggle.
2. Loaded and explored the dataset using Python and Pandas.
3. Imported the dataset into MySQL.
4. Created the database `retail_analytics`.
5. Stored the data in the table `retail_segmentation_data`.
6. Performed SQL analysis using aggregate functions and GROUP BY.
7. Connected the dataset to Power BI.
8. Created two dashboard pages with KPI cards, charts, and slicers.
9. Analysed the results and prepared business recommendations.

---

## 6. SQL Analysis

SQL was used to analyse customer spending and payment preferences.

The SQL queries are available in:

[`sql/retail_analysis.sql`](sql/retail_analysis.sql)

### 6.1 Average Monthly Spend by Customer Segment

**Business Question:** Which customer segment spends the most on average?

```sql
SELECT
    customer_segment,
    AVG(avg_monthly_spend) AS average_monthly_spend
FROM retail_segmentation_data
GROUP BY customer_segment
ORDER BY average_monthly_spend DESC;
```

**Results:**

| Customer Segment | Average Monthly Spend |
|---|---:|
| High_Value | 463.77 |
| Occasional | 381.60 |
| Regular | 270.16 |
| Loyal | 245.25 |

**Insight:** High_Value customers have the highest average monthly spending, while Loyal customers have the lowest.

### 6.2 Overall Average Monthly Spend

**Business Question:** What is the average monthly spending across all customers?

```sql
SELECT
    AVG(avg_monthly_spend) AS overall_average_monthly_spend
FROM retail_segmentation_data;
```

**Result:** 335.29

### 6.3 Customer Distribution by Payment Method

**Business Question:** Which payment method is most commonly used?

```sql
SELECT
    payment_method,
    COUNT(*) AS customer_count
FROM retail_segmentation_data
GROUP BY payment_method
ORDER BY customer_count DESC;
```

**Results:**

| Payment Method | Customers | Share |
|---|---:|---:|
| Card | 24,953 | 49.91% |
| UPI | 14,898 | 29.80% |
| Wallet | 10,149 | 20.30% |
| **Total** | **50,000** | **100%** |

**Insight:** Card is the most commonly used payment method.

### 6.4 Average Monthly Spend by Payment Method

**Business Question:** Does the payment method have a noticeable relationship with average customer spending?

```sql
SELECT
    payment_method,
    AVG(avg_monthly_spend) AS average_monthly_spend
FROM retail_segmentation_data
GROUP BY payment_method
ORDER BY average_monthly_spend DESC;
```

**Insight:** Average monthly spending is almost the same across Card, UPI, and Wallet users.

---

## 7. Power BI Dashboard

The Power BI dashboard contains two pages. Both pages follow a consistent green colour theme and include KPI cards, charts, and interactive slicers.

### 7.1 Customer Overview

![Customer Overview Dashboard](screenshots/customer_overview.png)

**Key Performance Indicators (KPIs)**

| KPI | Value |
|---|---:|
| Total Customers | 50K |
| Average Annual Income | 44.07K |
| Average Monthly Spend | 335.29 |
| Average Age | 44.00 |

**Visualisations**

| Chart | Description |
|---|---|
| Customers by Segment | Distribution of customers across four segments |
| Spend by Segment | Average monthly spending by customer segment |
| Spend by Payment Method | Spending comparison across payment methods |
| Customers by Age Group | Distribution of customers across age groups |
| Customers by Region | Regional customer distribution |
| Spend by Region | Average spending across different regions |

**Interactive Slicers:**
- Payment Method
- Region

**Key Observations:**

- Occasional customers represent the largest segment (44.22%).
- High_Value customers represent approximately 10.55% of the customer base.
- High_Value customers have the highest average monthly spend (463.77).
- Average spending is almost similar across all three regions.

**Dashboard Note:** The original region visualisation used the sum of customer IDs rather than a customer count. Its displayed values should not be interpreted as customer counts. The regional percentages should be verified using a proper customer count measure.

### 7.2 Customer Behaviour Analysis

![Customer Behaviour Analysis Dashboard](screenshots/customer_behaviour_analysis.png)

**Key Performance Indicators (KPIs)**

| KPI | Value |
|---|---:|
| Average Purchase Frequency | 4.88 |
| Average Discount Usage | 0.28 |
| Average Return Rate | 0.15 |
| Average Browsing Time | 61.07 minutes |

**Visualisations**

| Chart | Description |
|---|---|
| Purchase Frequency by Segment | Compares purchasing frequency across segments |
| Discount Usage by Segment | Compares discount usage across segments |
| Return Rate by Segment | Compares customer return rates |
| Browsing Time by Segment | Shows average browsing time |
| Support Interactions by Segment | Compares customer support interactions |

**Interactive Slicers:**
- Customer Segment
- Region

**Key Observations:**

- High_Value customers have the highest purchase frequency (approximately 8.5).
- Occasional customers have the lowest purchase frequency (approximately 3.3).
- Loyal customers have the second-highest purchase frequency but the lowest average monthly spending.
- Discount usage and return rates are relatively similar across segments.
- Regular customers have the highest average browsing time.

**Note:** Values read from charts without data labels are approximate.

---

## 8. Key Findings

Based on the SQL analysis and Power BI dashboard, the following findings were identified:

1. The dataset contains 50,000 customers.
2. The average customer age is 44 years.
3. The average annual income is 44.07K.
4. The overall average monthly spending is 335.29.
5. Occasional customers form the largest segment, representing approximately 44.22% of customers.
6. High_Value customers spend the most, with an average monthly spend of 463.77.
7. Loyal customers have the lowest average monthly spending (245.25), despite having the second-highest purchase frequency.
8. Card is the most commonly used payment method, accounting for approximately 49.91% of customers.
9. Spending differences across regions and payment methods are very small.
10. Purchase frequency shows a more noticeable difference between customer segments than discount usage, return rate, or support interactions.

---

## 9. Business Recommendations

Based on the findings, the following recommendations could be considered by a retail business.

| # | Recommendation | Reason |
|---|---|---|
| 1 | Retain High_Value customers through personalised offers and early access. | They have the highest average spending and purchase frequency. |
| 2 | Increase spending among Loyal customers through product bundles and relevant add-ons. | They purchase frequently but have the lowest average monthly spending. |
| 3 | Improve engagement with Occasional customers through personalised recommendations and reminders. | They represent the largest segment but have the lowest purchase frequency. |
| 4 | Test discount campaigns before implementing them widely. | Discount usage is relatively similar across customer segments. |
| 5 | Review the shopping experience for Regular customers. | They have the highest browsing time but only the third-highest purchase frequency. |
| 6 | Monitor product returns across all segments. | Return rates are very similar across customer segments. |
| 7 | Maintain support for all major payment methods. | Average spending is almost identical across Card, UPI, and Wallet users. |

**Note:** These recommendations are based on descriptive analysis. They should be tested before implementing business changes.

---

## 10. Project Limitations

- Customer segments were already available in the original dataset.
- No machine learning or clustering algorithm was implemented.
- Currency and time-period definitions were not confirmed.
- Discount usage and return rates are displayed as decimal values.
- The analysis identifies patterns and relationships, not direct causes.
- Average monthly spending does not directly match purchase frequency multiplied by average order value.
- Some chart observations are approximate because data labels were not available.
- The regional customer distribution visualisation requires correction because it used the sum of customer IDs instead of customer counts.

---

## 11. Repository Structure

```text
Retail-analytics-Customer-Segmentation_/
│
├── README.md
│
├── Retail_Customer_Segmentation_Project_Report.pdf
│
├── sql/
│   └── retail_analysis.sql
│
└── screenshots/
    ├── customer_overview.png
    └── customer_behaviour_analysis.png
```

### Project Report

For a detailed explanation of the analysis, findings, and dashboard, refer to:

[Retail Customer Segmentation Project Report (PDF)](Retail_Customer_Segmentation_Project_Report.pdf)

---

## Author

**Yash Choudhary**

GitHub: [YashC001](https://github.com/YashC001)

Live Website: [Retail Customer Segmentation Analysis](https://stunning-toffee-10b24f.netlify.app/)

Dataset: [Kaggle – Online Retail Customer Classification Dataset](https://www.kaggle.com/datasets/rohit8527kmr7518/online-retail-customer-classification-dataset)

**Project Tools:** Python | Pandas | MySQL | SQL | Power BI
