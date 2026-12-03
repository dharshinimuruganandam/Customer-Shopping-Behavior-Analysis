# Customer Shopping Behavior Analysis

## Project Overview
This project focuses on analyzing customer shopping behavior to identify purchasing patterns, customer preferences, and business insights. The analysis uses Python for data cleaning and exploratory data analysis, MySQL for querying business-related questions, and Power BI for interactive data visualization.

## Business Objectives
- Understand customer purchasing patterns.
- Analyze revenue across different customer segments.
- Identify popular products and categories.
- Evaluate the impact of discounts and subscriptions on purchasing behavior.
- Compare shipping preferences and customer spending.
- Provide actionable insights to support business decisions.

## Tools & Technologies
- **Python:** Data cleaning, preprocessing, and exploratory data analysis.
- **Pandas & NumPy:** Data manipulation and analysis.
- **Jupyter Notebook:** Python development environment.
- **MySQL:** Database management and SQL-based analysis.
- **Power BI:** Interactive dashboard creation.
- **GitHub:** Project documentation and version control.

## Project Workflow

### 1. Data Loading and Exploration
- Imported the customer shopping dataset using Pandas.
- Examined dataset dimensions, column information, and statistical summaries.
- Identified missing values and duplicate records.

### 2. Data Cleaning and Preprocessing
- Handled missing values in the Review Rating column using category-wise median values.
- Standardized column names.
- Checked and handled duplicate records.
- Performed data type validation.
- Created additional features such as age groups and purchase frequency categories.

### 3. SQL Analysis

Loaded the cleaned customer shopping dataset into MySQL and performed analysis using 10 business-driven SQL queries.

**Business Questions Explored:**

1. Which gender contributes more revenue to the business?
2. Which customers used discounts but still spent more than the average purchase amount?
3. What are the top 5 products based on average customer ratings?
4. How does shipping type affect the average purchase amount?
5. How do subscribers and non-subscribers differ in spending and revenue?
6. Which products have the highest percentage of discounted purchases?
7. How can customers be segmented into New, Returning, and Loyal customers?
8. What are the top 3 most purchased products in each category?
9. Are customers with more than 5 previous purchases more likely to subscribe?
10. Which age group contributes the highest revenue?

**SQL Concepts Used:**
- Aggregate Functions
- GROUP BY and ORDER BY
- Subqueries
- CASE Statements
- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER)
- Filtering and Sorting



### 4. Power BI Dashboard

Developed an interactive Power BI dashboard to analyze customer shopping behavior and present key business metrics through visualizations and KPIs.

**Key Dashboard Features:**
- Total Number of Customers
- Average Purchase Amount
- Average Review Rating
- Customer Distribution by Subscription Status
- Revenue by Product Category
- Sales by Product Category
- Revenue and Sales Analysis by Age Group
- Interactive filters for Gender, Category, Subscription Status, and Shipping Type

**Dashboard Preview:**

### Dashboard Preview

[![Customer Behavior Dashboard](powerbi/customer_behavior_dashboard.png)](powerbi/customer_behavior_dashboard.png)

Click the dashboard image to view it in full size.



## Project Structure

```text
Customer-Shopping-Behavior-Analysis/
│
├── data/
│   ├── customer_shopping_behavior.csv
│   └── customer_shopping_cleaned.csv
│
├── python/
│   └── analysis.ipynb
│
├── sql/
│   └── customer_shopping_analysis.sql
│
├── powerbi/
│   └── customer_behavior_dashboard.pbix
│
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## How to Run the Project

### Step 1: Clone the Repository
```bash
git clone https://github.com/dharshinimuruganandam/Customer-Shopping-Behavior-Analysis.git
```

### Step 2: Install Required Libraries
```bash
pip install -r requirements.txt
```

### Step 3: Configure MySQL
- Install and start MySQL.
- Create the `customer_shopping` database.
- Configure your local `.env` file using `.env.example` as a template.
- Never upload your actual `.env` file or database password.

### Step 4: Run Python Analysis
Open `python/analysis.ipynb` in VS Code or Jupyter Notebook and execute the cells in order.

### Step 5: Run SQL Queries
Import the cleaned dataset into MySQL and execute the queries in the SQL folder.

### Step 6: Open Power BI Dashboard
Open the `.pbix` file using Power BI Desktop. Update the data source connection if required.

## Skills Demonstrated
- Data Cleaning and Preprocessing
- Exploratory Data Analysis (EDA)
- Python Programming
- Pandas and NumPy
- SQL Queries and Joins
- Common Table Expressions (CTEs)
- Window Functions
- Data Visualization
- Power BI Dashboard Development
- Business Insights and Analytical Thinking

## Conclusion
This project demonstrates an end-to-end data analytics workflow, from raw dataset preparation and SQL-based business analysis to interactive Power BI reporting. It helped develop practical skills in transforming raw data into meaningful business insights.

---
**If you find this project useful, feel free to explore the repository!**