# Business Operations Analysis | SQL Server & Power BI

An end-to-end business analytics project exploring operational performance, order fulfilment, regional performance, customer contribution and delivery efficiency using SQL Server and Power BI.

The objective of this project is to transform operational data into meaningful business insights and practical recommendations that can support management decision-making.

---

## Dashboard Preview

### Page 1 – Executive Overview
![Executive Overview](https://raw.githubusercontent.com/PrajilaArickath/SQL_Business_Operations_Analysis/main/05_Dashboard/01_Executive_Overview.png)

### Page 2 – Operational & Delivery Analysis
![Operational and Delivery Analysis](https://raw.githubusercontent.com/PrajilaArickath/SQL_Business_Operations_Analysis/main/05_Dashboard/02_Operational_And_Delivery_Analysis.png)

### Page 3 – Management Insights & Recommendations
![Management Insights and Recommendations](https://raw.githubusercontent.com/PrajilaArickath/SQL_Business_Operations_Analysis/main/05_Dashboard/03_Management_Insights_and_Recommendations.png)

---

## Quick Links

- [Dataset (Excel workbook)](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/01_Dataset/Business_Operations_Analysis_database.xlsx)
- [SQL Queries](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/tree/main/02_SQL_Queries)
- [Business Analysis](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/tree/main/03_Analysis)
- [Findings and Recommendations](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/tree/main/04_Findings_and_Recommendations)
- [Power BI Dashboard (.pbix)](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/05_Dashboard/BUSINESS_OPERATIONS_ANALYSIS_DASHBOARD.pbix)

---

## Project Overview

This project analyses business operations across four key datasets: Customers, Orders, Deliveries and Operations Staff.

Using SQL queries and an interactive Power BI dashboard, the analysis identifies performance gaps, regional operational challenges, customer contribution patterns and delivery delays.

## Business Objectives

- Evaluate overall business and order performance.
- Identify regional differences in order completion, pending orders and cancellations.
- Analyse monthly business performance and trends.
- Identify high-value customers and customer revenue contribution.
- Evaluate delivery performance and regional delivery delays.
- Review workforce distribution across departments and regions.
- Translate analytical findings into actionable management recommendations.

## Tools & Technologies

- **SQL Server (SSMS):** Data querying, aggregation, joins, business analysis and KPI calculations.
- **Power BI Desktop:** Data modelling, DAX measures, interactive dashboards and visual analysis.
- **Excel:** Dataset review and organisation.
- **GitHub:** Project documentation, version control and portfolio presentation.

## Dataset Overview

The dataset is provided as a single Excel workbook, [Business_Operations_Analysis_database.xlsx](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/01_Dataset/Business_Operations_Analysis_database.xlsx), with four sheets:

| Table | Records | Description |
|---|---|---|
| Customers | 100 | Customer information |
| Orders | 500 | Order values, dates, regions and statuses |
| Deliveries | 500 | Delivery statuses and delivery performance |
| Operations Staff | 20 | Employee and departmental distribution |
| **Total** | **1,120** | Records across four tables |

Currency: AED

## Key Business Performance Metrics

| KPI | Result |
|---|---|
| Total Orders | 500 |
| Total Order Value | AED 3,452,933.76 |
| Average Order Value | AED 6,905.87 |
| Completed Orders | 352 |
| Pending Orders | 98 |
| Cancelled Orders | 50 |
| Order Completion Rate | 70.40% |
| On-Time Delivery Rate | 85.51% |

## Key Business Findings

### 1. Regional Order Performance

- North recorded 127 orders, with a completion rate of 60.63%.
- South recorded 122 orders, with a completion rate of 59.84%.
- East and West achieved higher completion rates of 80.80% and 80.16%.
- All 98 pending orders were concentrated in North and South.
- East and West accounted for 49 of the 50 cancelled orders.

**Business implication:** Different regions face different operational challenges. North and South require attention to pending orders, while East and West require investigation into cancellations.

### 2. Monthly Business Performance

- November recorded the highest order value at AED 334,166.80.
- December recorded the highest order count with 44 orders.
- January achieved the highest completion rate at 81.40%.
- September recorded the lowest completion rate at 57.50%.

**Business implication:** Monthly performance monitoring can help management identify fluctuations in order fulfilment and investigate periods of weaker performance.

### 3. Customer Performance

- The top 10 customers contributed AED 506,648.35 in order value.
- This represents 14.67% of total order value.
- The remaining customers contributed 85.33%.

**Business implication:** Maintaining high-value customer relationships while developing the wider customer base can support sustainable business growth.

### 4. Delivery Performance

- Total deliveries: 500.
- Delivered on time: 301.
- Delayed: 51.
- In Transit: 98.
- Cancelled: 50.
- On-time delivery rate: 85.51% of physically delivered orders.

Regional delay rates among physically delivered orders:

| Region | Delivery Delay Rate |
|---|---|
| South | 32.88% |
| North | 31.17% |
| East | 1.98% |
| West | 0.99% |

**Business implication:** Delivery delays are concentrated in North and South, indicating the need for further investigation into regional delivery processes.

### 5. Workforce Distribution

- Total operations staff: 20.
- Each region has five employees.
- Operations has the largest departmental workforce, with six employees.
- Customer Service and Logistics have five employees each.
- Warehouse has four employees.

**Business implication:** Workforce distribution provides an overview of resource allocation. Additional productivity and workload data would be required to evaluate staffing effectiveness.

## Management Recommendations

1. Investigate pending-order backlogs in North and South.
2. Review regional logistics processes to reduce delivery delays.
3. Investigate cancellation reasons in East and West.
4. Monitor monthly order completion performance.
5. Strengthen customer retention and repeat-purchase opportunities.
6. Review workforce responsibilities against operational requirements.

## SQL Analysis

The SQL scripts are in the [02_SQL_Queries](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/tree/main/02_SQL_Queries) folder:

| Script | Focus |
|---|---|
| [01_Database_and_Table_Setup.sql](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/02_SQL_Queries/01_Database_and_Table_Setup.sql) | Database and table creation |
| [02_SQL_Joins.sql](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/02_SQL_Queries/02_SQL_Joins.sql) | INNER JOIN and LEFT JOIN queries |
| [03_Aggregations_and_Grouping.sql](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/02_SQL_Queries/03_Aggregations_and_Grouping.sql) | Aggregate functions and GROUP BY |
| [04_Subqueries.sql](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/02_SQL_Queries/04_Subqueries.sql) | Subqueries |
| [05_CTEs.sql](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/02_SQL_Queries/05_CTEs.sql) | Common Table Expressions |
| [06_Window_Functions.sql](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/02_SQL_Queries/06_Window_Functions.sql) | Window functions |
| [07_Business_Analysis.sql](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/02_SQL_Queries/07_Business_Analysis.sql) | Business KPI and performance analysis |

The business analysis covers:

- Overall business performance
- Regional business performance
- Regional order status analysis
- Monthly business performance
- Top customers by order value
- Customer revenue contribution
- Overall delivery performance
- Regional delivery performance
- Delayed delivery investigation
- Operations staff distribution
- Customer revenue concentration analysis

SQL techniques used include:

- SELECT, WHERE and ORDER BY
- GROUP BY and aggregate functions
- INNER JOIN and LEFT JOIN
- CASE statements
- Subqueries and conditional aggregation
- Common Table Expressions (CTEs)
- Window functions
- Common business KPI calculations
- NULL handling and data analysis

## Power BI Dashboard

The interactive dashboard contains three pages (screenshots are shown in the Dashboard Preview above). The Power BI file can be downloaded here: [BUSINESS_OPERATIONS_ANALYSIS_DASHBOARD.pbix](https://github.com/PrajilaArickath/SQL_Business_Operations_Analysis/blob/main/05_Dashboard/BUSINESS_OPERATIONS_ANALYSIS_DASHBOARD.pbix)

**Page 1 – Executive Overview**
- Overall business KPIs
- Order status distribution
- Regional order performance
- Monthly order value trend
- Top customer analysis

**Page 2 – Operational & Delivery Analysis**
- Delivery status distribution
- Regional delivery performance
- Delayed delivery analysis
- Workforce distribution
- Regional delivery delay rates

**Page 3 – Management Insights & Recommendations**
- Key operational findings
- Regional performance challenges
- Order fulfilment issues
- Management recommendations

## Project Structure

```
SQL_Business_Operations_Analysis/
│
├── 01_Dataset/
│   └── Business_Operations_Analysis_database.xlsx
│
├── 02_SQL_Queries/
│   ├── 01_Database_and_Table_Setup.sql
│   ├── 02_SQL_Joins.sql
│   ├── 03_Aggregations_and_Grouping.sql
│   ├── 04_Subqueries.sql
│   ├── 05_CTEs.sql
│   ├── 06_Window_Functions.sql
│   └── 07_Business_Analysis.sql
│
├── 03_Analysis/
│   └── 01_Business_Performance_Analysis.md
│
├── 04_Findings_and_Recommendations/
│   └── 01_Final_Business_Findings_and_Recommendations.md
│
├── 05_Dashboard/
│   ├── BUSINESS_OPERATIONS_ANALYSIS_DASHBOARD.pbix
│   ├── 01_Executive_Overview.png
│   ├── 02_Operational_And_Delivery_Analysis.png
│   └── 03_Management_Insights_and_Recommendations.png
│
└── README.md
```

## Project Limitations

- The dataset does not include detailed reasons for order cancellations or delivery delays.
- The Operations Staff table does not contain a direct employee-to-delivery assignment, so individual employee performance cannot be evaluated.
- Further investigation is required to establish the root causes of regional operational differences.

## Conclusion

This project demonstrates how SQL Server and Power BI can be used together to analyse business operations, identify performance gaps and communicate actionable insights.

The analysis moves beyond reporting business figures to investigate operational patterns and translate findings into recommendations that can support management decisions.

---

**Prajila Mele Arickath**
Business Operations | Business Analytics | SQL | Power BI
[GitHub Profile](https://github.com/PrajilaArickath)
