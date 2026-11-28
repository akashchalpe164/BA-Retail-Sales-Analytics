Retail & Sales Analytics

# Project Title
Retail & Sales Analytics: Data-Driven Business Performance Analysis Using SQL, R and Power BI

# Executive Summary
The objective of this project is to analyze retail sales data and generate meaningful business insights using SQL, R Programming and Microsoft Power BI.
The project focuses on identifying sales trends, evaluating regional performance, analyzing product profitability, comparing sales channels and developing a predictive model for profit estimation.

# Problem Definition
Retail businesses generate large volumes of sales data. Without proper analysis, management may face challenges in identifying profitable products, understanding regional performance and making informed business decisions.
This project uses data analytics techniques to transform raw sales data into actionable business insights.

# Business Relevance
- Improve sales and profitability analysis.
- Identify high-performing regions and products.
- Understand Online vs Offline sales performance.
- Support data-driven management decisions.
- Estimate profit using predictive modeling.

# Project Scope
The project covers:
- SQL Data Extraction and Cleaning
- Exploratory Data Analysis using R
- Statistical and Predictive Modeling
- Interactive Power BI Dashboard Development
  
# Tech Stack
Technology| Purpose
PostgreSQL| Database Management
pgAdmin| SQL Query Execution
R Programming| Exploratory Analysis and Modeling
dplyr| Data Manipulation
ggplot2| Data Visualization
Base R (lm)| Multiple Linear Regression
Microsoft Power BI| Interactive Dashboard

# Data Pipeline & Architecture
Data Flow
flowchart TD
    A[Raw Sales Dataset] --> B[PostgreSQL Database]
    B --> C[SQL Data Cleaning]
    C --> D[Joins and Analytical Queries]
    D --> E[Final Analytical Dataset]
    E --> F[RStudio]
    F --> G[Exploratory Data Analysis]
    G --> H[Predictive Modeling]
    H --> I[Model Evaluation]
    I --> J[Power BI Dashboard]
    J --> K[Business Insights]

# Pipeline Explanation
1. Raw Sales and Orders datasets were used as input.
2. PostgreSQL was used for database creation and data cleaning.
3. SQL joins and analytical queries were performed.
4. The final analytical dataset was imported into RStudio.
5. EDA, visualizations, correlation analysis and regression modeling were performed.
6. Results were used to support the Power BI dashboard and business analysis.

# Key SQL Code Highlights
The project uses PostgreSQL for data extraction, transformation and analytical queries.

Query 1: INNER JOIN
Purpose: Combine Sales and Orders datasets using Order ID.
Business Need: To integrate sales information with order details such as region, country, sales channel and order priority.

SELECT
    s."Order ID",
    o."Region",
    o."Country",
    s."Item Type",
    s."Total Revenue",
    s."Total Profit"
FROM sales s
INNER JOIN orders o
ON s."Order ID" = o."Order ID";

Query 2: Common Table Expression (CTE)

Purpose: Organize analytical calculations into a readable query.
Business Need: To summarize revenue and profit by region.
WITH Region_Analysis AS (
    SELECT
        region,
        SUM(total_revenue) AS total_revenue,
        SUM(total_profit) AS total_profit
    FROM final_analytical_dataset
    GROUP BY region
)
SELECT *
FROM Region_Analysis
ORDER BY total_profit DESC;

Query 3: Window Function
Purpose: Rank regions according to profitability.
Business Need: To identify high-performing and low-performing regions.

SELECT
    region,
    SUM(total_profit) AS total_profit,
    RANK() OVER (
        ORDER BY SUM(total_profit) DESC
    ) AS profit_rank
FROM final_analytical_dataset
GROUP BY region;

Note: Adjust the table and column names in these examples to match your actual PostgreSQL schema and executed queries.

# R Modeling Insights & Validation
Exploratory Data Analysis (EDA)
RStudio was used to perform:

- Dataset structure and summary analysis.
- Region-wise sales and profit analysis.
- Product-wise revenue and profit analysis.
- Sales channel analysis.
- Order priority analysis.
- Missing value and duplicate checks.
- Outlier detection using the IQR method.
- Correlation analysis among numerical variables.

# Data Visualization
The following visualizations were created using ggplot2:

- Revenue Distribution
- Profit Distribution
- Region-wise Profit Analysis
- Product-wise Revenue Analysis
- Sales Channel-wise Profit Analysis

# Predictive Modeling
Model Used: Multiple Linear Regression
Target Variable: Total Profit
Independent Variables:

- Units Sold
- Unit Price
- Unit Cost
- Region
- Item Type
- Sales Channel
- Order Priority

# Model Validation
The dataset was divided into:

- 80% Training Data
- 20% Testing Data

Model performance was evaluated using:

- RMSE (Root Mean Squared Error)
- R² (R-Squared)

# Actual Model Results:
- RMSE: [Insert actual R output]
- R²: [Insert actual R output]

# Model Interpretation
The regression coefficients help understand the relationship between the selected business variables and Total Profit.
Diagnostic plots and actual model findings should be added after reviewing the regression output.

# Dashboard Preview
Page 1 – Executive Sales Overview
This dashboard page provides an overall view of business performance through KPI cards, sales trends and interactive filters.

Key Components:
- Total Orders
- Total Revenue
- Total Profit
- Total Units Sold
- Profit Margin
- Monthly Sales and Profit Trend
- Region-wise Revenue
- Product-wise Profit
- Sales Channel Analysis

# Dashboard Screenshot:
<img width="1165" height="653" alt="image" src="https://github.com/user-attachments/assets/7a79d349-f595-4215-86cd-2b23257aaf3c" />

Page 2 – Regional & Product Analysis
This page focuses on regional and product-level performance.

# Key Components:
- Region-wise Profit Performance
- Country-wise Revenue Analysis
- Product-wise Units Sold Analysis
- Sales Channel-wise Profit Analysis
- Order Priority Analysis

# Dashboard Screenshot:
<img width="1171" height="648" alt="image" src="https://github.com/user-attachments/assets/c17b5adf-e92c-42ff-9775-f18532eaf160" />

Interactive Filters
- Year
- Month
- Region
- Sales Channel

# Business Insights & Strategic Recommendations
The following are the business decisions this analysis is designed to support. Final recommendations should be confirmed using actual dashboard and model results.
1. Regional Performance: Management should prioritize regions with stronger profit performance and investigate regions with comparatively lower profitability.
2. Product Strategy: Identify high-revenue and high-profit products and use the findings to guide product promotion and inventory planning.
3. Sales Channel Optimization: Compare Online and Offline revenue and profitability before allocating marketing budgets and sales resources.
4. Order Priority Management: Review order priority patterns to improve operational planning and order fulfillment.
5. Profit Planning: Use the regression model as an analytical support tool for estimating profit, while considering its RMSE and R² before making decisions.

# Project Deliverables
- SQL Database and Analytical Queries
- Cleaned Analytical Dataset
- R EDA and Visualization Scripts
- Predictive Regression Model
- Model Evaluation Results
- Interactive Power BI Dashboard
- Business Insights and Recommendations

# Conclusion
This Retail & Sales Analytics project demonstrates how SQL, R Programming and Power BI can be integrated to analyze business data.

The project transforms raw sales information into analytical outputs and interactive dashboards that can support data-driven decision-making.

# Author & Project Information

Project: Retail & Sales Analytics
Domain: Retail & Sales Analytics
Technologies: PostgreSQL, R Programming and Power BI

# Project Guide: Vishwadeep Mankar.
