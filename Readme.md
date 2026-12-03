# Olist E-commerce Sales Analysis

An end-to-end analysis of a Brazilian e-commerce marketplace using **Excel, MySQL and Power BI**. The goal is to understand what drives revenue, where customers are, and how delivery performance affects customer satisfaction.

## Dataset

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle). It contains about 100K orders placed between 2016 and 2018, with order, customer, product, seller, payment and review data.

For this project, the tables were merged into one master table (one row per item sold) with these extra columns: order month, delivery days and a late/on-time flag.

## Tools Used

| Tool | Used for |
|---|---|
| **Excel** | Data cleaning, pivot tables, KPI cards and a one-page dashboard |
| **MySQL** | 18 SQL queries answering business questions |
| **Power BI** | 3-page interactive dashboard with DAX measures and slicers |

## Key Findings

- **Total revenue was R$ 13.59M** from 98,666 orders and 95,420 customers. Average order value was **R$ 137.75**.
- **Revenue peaked in November 2017** at about R$ 1.01M, up from R$ 664K in October (the Black Friday effect).
- **The top 3 categories by revenue** were health_beauty (R$ 1.26M), watches_gifts (R$ 1.21M) and bed_bath_table (R$ 1.04M).
- **São Paulo (SP) places 42% of all orders** (41,375 of 98,666), far ahead of Rio de Janeiro (12,762) and Minas Gerais (11,544).
- **Late deliveries hurt satisfaction.** 7.9% of delivered orders arrive late, and they average a review score of **2.55**, compared with **4.21** for on-time orders.
- **Northern states have the slowest delivery** (RR, AP and AM take over 25 days), against an overall average of 12 days.
- **Only about 3% of customers ordered more than once**, which points to a large retention opportunity.

## Recommendations

1. **Improve delivery reliability**, especially in northern states, since late orders cut review scores by about 1.7 points.
2. **Launch retention campaigns** (email offers, loyalty rewards) because about 97% of customers never reorder.
3. **Plan inventory and promotions for November**, when demand peaks, and focus on the top categories.
4. **Use more realistic delivery estimates** for far-away states to set the right customer expectations.

## Dashboard Preview

### Power BI: Overview
![Overview](images/powerbi_overview.png)

### Power BI: Customers and Geography
![Customers](images/powerbi_customers.png)

### Power BI: Delivery and Reviews
![Delivery](images/powerbi_delivery.png)

### Excel Dashboard
![Excel Dashboard](images/excel_dashboard.png)

## Repository Structure

```
olist-ecommerce-analysis/
├── README.md
├── sql/                 # MySQL queries (Q1-Q18)
├── excel/               # Excel workbook with pivots and dashboard
├── powerbi/             # Power BI report (.pbix)
└── images/              # Dashboard screenshots
```

## SQL Questions Answered

1. Total revenue, orders, customers and sellers
2. Orders by status
3. Top 10 categories by revenue
4. Orders by state and top cities
5. Revenue by month and by year
6. Average order value
7. Average delivery time overall and by state
8. Late vs on-time deliveries, and their effect on review scores
9. Lowest-rated categories
10. Top sellers and top customers
11. Freight cost by state

## Power BI Measures (DAX)

```
Total Revenue = SUM(master[price])
Total Orders = DISTINCTCOUNT(master[order_id])
Total Customers = DISTINCTCOUNT(master[customer_unique_id])
Avg Order Value = DIVIDE([Total Revenue], [Total Orders])
Avg Delivery Days = AVERAGE(master[delivery_days])
Avg Review Score = AVERAGE(master[review_score])
Late Delivery % =
DIVIDE(
    CALCULATE(COUNTROWS(master), master[late_delivery] = "Late"),
    CALCULATE(COUNTROWS(master), master[late_delivery] IN {"Late", "On time"})
)
```

## How to Use

1. Download the dataset from Kaggle (link above).
2. Open the `.xlsx` file in Excel or WPS, or the `.pbix` file in Power BI Desktop.
3. To rerun the SQL, load the merged data into MySQL and run the queries in the `sql` folder.
