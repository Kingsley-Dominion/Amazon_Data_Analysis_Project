# Amazon Business Analysis in R

## Project Overview

This project uses **R and the tidyverse ecosystem** to analyze Amazon sales data and uncover patterns across revenue, profitability, products, brands, customers, geography, payment methods, discounts, and time.

The objective is not simply to report sales figures, but to answer a broader business question:

> **What factors are driving sales and profitability, and where are the strongest opportunities for business growth and optimization?**

The analysis transforms raw transaction-level data into business performance metrics and visual insights that can support decisions around product strategy, pricing, promotions, customer management, and geographic expansion.

---

## Business Questions

The analysis investigates questions such as:

* How much revenue and profit is being generated?
* How is sales performance changing over time?
* Which products generate the most revenue?
* Which products perform poorly?
* Which brands contribute the most sales and profit?
* Which product categories are strongest?
* Which cities and states generate the highest sales?
* Which customers generate the most revenue and profit?
* How are customers paying?
* What is the distribution of order statuses?
* How do discounts affect profit margins?
* Which variables have strong relationships with sales and profit?
* Are there identifiable areas for commercial optimization?

---

## Dataset

The analysis uses an Amazon transactional sales dataset imported from a CSV file.

The script loads the dataset into an R dataframe called:

```r
amazon
```

The dataset contains transaction-level information used to analyze:

* Orders
* Customers
* Products
* Brands
* Categories
* Locations
* Payment methods
* Discounts
* Shipping costs
* Taxes
* Sales amounts
* Order dates
* Order status

The script begins by inspecting the structure and dimensions of the dataset before proceeding with analysis.

---

# Analytical Workflow

The project follows a structured analytical workflow:

```text
Raw Transaction Data
        ↓
Data Import
        ↓
Data Preparation & Cleaning
        ↓
Feature Engineering
        ↓
KPI Calculation
        ↓
Business Segmentation
        ↓
Trend Analysis
        ↓
Profitability Analysis
        ↓
Visualization
        ↓
Business Insights
```

---

# 1. Data Preparation

The analysis converts `OrderDate` into a proper date format and creates additional time-based variables:

* `OrderYear`
* `OrderMonth`
* `MonthName`

It also creates two important business metrics:

### Profit

```r
Profit = TotalAmount - (Quantity * UnitPrice + ShippingCost + Tax)
```

### Profit Margin

```r
ProfitMargin = Profit / TotalAmount * 100
```

These transformations turn raw transaction fields into metrics that can be used for profitability analysis.

The script also performs a missing-value assessment to identify columns containing incomplete records.

---

# 2. Overall Business KPIs

Four core business KPIs are calculated:

* **Total Sales**
* **Total Profit**
* **Total Orders**
* **Total Customers**

The analysis uses aggregation functions and distinct counts to establish the overall scale of the business.

These KPIs provide the baseline for all subsequent segmentation.

---

# 3. Time-Based Performance Analysis

The project examines performance at both monthly and yearly levels.

### Monthly Analysis

Monthly sales, profit, order volume, and average profit margin are calculated.

This makes it possible to identify:

* Growth and decline periods
* Seasonal patterns
* Changes in profitability
* Differences in monthly order activity

### Yearly Analysis

Yearly performance is evaluated using:

* Total Sales
* Total Orders
* Total Customers
* Average Order Value

This provides a higher-level view of business growth over time.

---

# 4. Product Performance

Products are ranked based on total sales.

The analysis calculates:

* Total Sales
* Total Quantity Sold
* Total Orders
* Average Order Value

It identifies both the **top-performing products** and the **least-performing products**.

### Why this matters

Revenue concentration can reveal which products are carrying the business and which products may require:

* Better marketing
* Pricing adjustments
* Inventory review
* Promotional support
* Portfolio rationalization

---

# 5. Brand Performance

Brands are evaluated based on:

* Total Sales
* Total Quantity Sold
* Total Orders
* Average Order Value
* Number of Products Sold

The project also identifies the top brands by revenue and separately visualizes brands by profit.

This distinction between **sales leadership and profit leadership** is important.

A brand can generate high revenue without necessarily generating the highest profit.

---

# 6. Category Performance

Product categories are analyzed using:

* Total Sales
* Total Quantity
* Total Orders
* Average Order Value
* Number of Unique Products

The analysis then visualizes sales by category, making it easier to compare the commercial contribution of different product segments.

---

# 7. Geographic Performance

The project evaluates sales geographically at multiple levels.

### City

The top-performing cities are ranked according to:

* Total Sales
* Total Orders
* Total Customers
* Average Order Value

### State

States are evaluated using:

* Total Sales
* Total Orders
* Number of Cities
* Total Customers
* Average Order Value

### Business value

Geographic analysis can help identify:

* High-value markets
* Geographic concentration
* Expansion opportunities
* Regional customer demand
* Areas requiring stronger commercial attention

---

# 8. Customer Analysis

The project identifies the top 10 customers based on sales contribution.

For each customer, the analysis calculates:

* Sales
* Profit
* Number of Orders

This creates a foundation for customer-value analysis and can help businesses identify high-value customers for retention and relationship management.

---

# 9. Payment Method Analysis

Sales and order volume are segmented by payment method.

The project then visualizes the sales distribution using a proportional chart.
This can help answer:

> Which payment channels contribute most to transaction value?

Understanding payment preferences can support decisions around checkout optimization and payment partnerships.

---

# 10. Order Status Analysis

Orders are segmented by their status and analyzed according to:

* Number of orders
* Sales value

This provides an operational perspective in addition to the financial analysis.

---

# 11. Discount and Profitability Analysis

Discounts are converted into analytical bands:

* No Discount
* 0–5%
* 5–10%
* 10–20%
* 20%+

The analysis then compares:

* Average Profit Margin
* Sales
* Number of Orders

across discount levels.

The resulting visualization examines the relationship between discounting and average profit margin.

### Business significance

This analysis addresses an important commercial question:

> **Are higher discounts generating enough sales to justify the potential reduction in profitability?**

The answer should be interpreted as an association rather than proof that discounts directly cause changes in margin.

---

# 12. Correlation Analysis

The project performs correlation analysis across key numerical variables:

* Quantity
* Unit Price
* Discount
* Shipping Cost
* Tax
* Total Amount
* Profit

A correlation matrix is generated and visualized as a heatmap.

This helps identify variables that move together and provides an initial basis for understanding relationships within the sales data.

However, correlation does not establish causation.

---

# 13. Data Visualization

The project uses **ggplot2** to convert analytical outputs into visual business insights.

Visualizations include:

### Sales Trends

* Monthly sales trend by year
* Yearly sales trend

### Product Performance

* Top 10 products by sales

### Brand Performance

* Top 10 brands by sales
* Top 10 brands by profit

### Category Performance

* Sales by category

### Geographic Performance

* Top 10 states by sales

### Payment Behavior

* Sales distribution by payment method

### Pricing & Profitability

* Discount impact on profit margin

### Statistical Relationships

* Correlation heatmap

---

# Key Analytical Insights

The project is structured to reveal several important dimensions of business performance.

## 1. Revenue is only one side of performance

The analysis deliberately calculates both **sales and profit**.

This is important because the highest-revenue product, brand, or category is not necessarily the most profitable.

A strong commercial analysis therefore asks:

> **Where are we generating revenue, and where are we actually creating value?**

---

## 2. Performance is concentrated across products and brands

Ranking products and brands makes it possible to identify the relatively small number of commercial contributors that may account for a significant portion of business performance.

This creates opportunities for:

* Inventory prioritization
* Marketing investment
* Product portfolio management
* Supplier negotiations
* Promotional planning

---

## 3. Discounting requires a profitability lens

A discount may increase transaction volume and sales while simultaneously reducing profit margin.

The discount analysis therefore encourages a more sophisticated question than:

> "Did sales increase?"

Instead:

> **"Did the incremental sales justify the margin sacrificed?"**

---

## 4. Geography can reveal expansion opportunities

Analyzing cities and states allows the business to distinguish between:

* Existing high-performing markets
* Underpenetrated markets
* Geographic concentration
* Potential expansion opportunities

This can support regional marketing and distribution decisions.

---

## 5. Customer concentration matters

The top-customer analysis highlights the customers contributing the most revenue and profit.

This can support customer segmentation and retention strategies, particularly when high-value customers account for a disproportionate share of commercial value.

---

# Tools & Technologies

### Programming Language

**R**

### Libraries

* `tidyverse` — Data manipulation and visualization
* `lubridate` — Date manipulation
* `scales` — Financial and numerical formatting
* `gridExtra` — Plot arrangement
* `corrplot` — Correlation visualization
* `viridis` — Visualization color palettes

These dependencies are explicitly loaded in the analysis script.

---

# R Skills Demonstrated

This project demonstrates practical R data-analytics skills including:

* CSV data import
* Data inspection
* Data cleaning
* Missing-value analysis
* Feature engineering
* Date manipulation
* Grouped aggregation
* Distinct counting
* Ranking
* Conditional categorization
* Profit calculation
* Profit-margin calculation
* Correlation analysis
* Data visualization
* Business KPI development
* Exploratory Data Analysis

---

# Project Structure

```text
Amazon-Business-Analysis/
│
├── Amazon Business Analysis.R
├── Amazon.csv
└── README.md
```

---

# How to Run the Project

## 1. Install R

Install R and preferably **RStudio**.

## 2. Install Required Packages

The script automatically checks for the required packages and installs them if they are unavailable:

```r
if (!require("tidyverse")) install.packages("tidyverse")
if (!require("lubridate")) install.packages("lubridate")
if (!require("scales")) install.packages("scales")
if (!require("gridExtra")) install.packages("gridExtra")
if (!require("corrplot")) install.packages("corrplot")
if (!require("viridis")) install.packages("viridis")
```

## 3. Update the Dataset Path

The current script references a local Windows path:

```r
amazon <- read.csv("C:/Users/HomePC/Documents/Projects/R/Amazon2/Amazon.csv")
```

Update this path to wherever `Amazon.csv` is stored on your computer.

## 4. Run the Script

Execute the script sequentially in RStudio.

The script will:

1. Import the data
2. Inspect the dataset
3. Prepare the data
4. Create analytical features
5. Calculate KPIs
6. Generate summary tables
7. Produce business visualizations
8. Generate a correlation heatmap

---

# Business Applications

The analytical framework used in this project can be transferred to real-world commercial environments.

For example, the same methodology can be used to answer:

### Sales

* Which products drive revenue?
* Which regions are growing?
* Which periods generate the highest sales?

### Profitability

* Which products generate the strongest margins?
* Which discounts are eroding profitability?
* Which brands create the most value?

### Customers

* Who are the highest-value customers?
* Where is revenue concentrated?
* Which customers should receive retention attention?

### Operations

* Which order statuses require attention?
* Which markets require additional distribution capacity?
* How does shipping cost relate to overall transaction economics?

---

# Limitations

The analysis is primarily **descriptive and exploratory**.

It identifies patterns and relationships but does not establish causal relationships.

For example:

> A higher discount level being associated with a lower profit margin does not, by itself, prove that the discount caused the decline.

Additional analysis such as regression, controlled experimentation, cohort analysis, or time-series modeling would be required to establish stronger causal or predictive conclusions.

The script also relies on the quality and completeness of the underlying Amazon dataset.

---

# Conclusion

This project demonstrates how R can be used to transform transactional sales data into a structured business intelligence analysis.

The workflow moves from:

**Raw Transactions → Data Preparation → KPI Development → Segmentation → Trend Analysis → Profitability Analysis → Visualization → Business Interpretation**

The strongest aspect of the project is the shift from simply asking **"How much did we sell?"** to asking:

> **Where is the business generating revenue, where is it generating profit, which customers/products/markets are driving performance, and what commercial factors may be influencing those outcomes?**

That is the foundation of data-driven business decision-making.

---

## Author

**Kingsley Agbo**

Data & Business Intelligence Analyst

