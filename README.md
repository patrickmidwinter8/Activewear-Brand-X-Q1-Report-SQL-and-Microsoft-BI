# Activewear-Brand-X-Q1-Report-SQL-and-Microsoft-BI
# Activewear Brand X – Business Performance & Data Analytics

## Project Overview

This project presents a business performance analysis of a real organisation operating within the activewear and sustainable clothing industry.

For confidentiality and data protection reasons, the organisation's actual name and identifying commercial information have been withheld. Throughout this report, the business is referred to as **Activewear Brand X**.

The project analyses business performance across the first quarter of 2026 (January–March), using SQL and Power BI to explore sales, profitability, marketing performance, customer behaviour, product performance and website activity.

SQL was used to create and query a structured business database, while Power BI was used to develop an interactive dashboard to present key performance indicators, trends and business insights.

The objective was to demonstrate how data analytics can support business understanding, performance monitoring and informed decision-making while maintaining the confidentiality of the organisation.

---

## Business Background

Activewear Brand X operates within the activewear industry, providing fitness clothing and products with a focus on sustainability.

The business generates data across several operational areas, including customer transactions, product information, marketing campaigns, returns, business expenses and website activity.

The purpose of this analysis was to bring these different areas together to provide a clearer overview of business performance.

The analysis focuses on the following areas:

- Sales revenue and profitability
- Marketing expenditure and campaign performance
- Customer demographics and purchasing behaviour
- Product sales and sustainability-related information
- Website traffic and customer engagement
- Business expenses and financial performance

The reporting period covers January to March 2026.

---

## Data Confidentiality & Disclosure

This project is based on data relating to a real business. The organisation's actual name has been replaced with **Activewear Brand X** to protect its identity and maintain confidentiality.

Certain identifying details and commercially sensitive information have been omitted, anonymised or adjusted where necessary. This includes business identifiers and selected customer, product and operational information.

Customer information has been handled in a way that avoids identifying individual customers. No personal customer details are disclosed in this portfolio.

Where data has been adjusted, anonymised or used illustratively, this is acknowledged in the relevant sections of the report. These adjustments were made to protect confidentiality and support the presentation of the analytical work.

The project is intended to demonstrate data analysis techniques, SQL development, Power BI reporting and business insight generation. It is not intended to disclose confidential company information or reveal the identity of the organisation.

---

## Project Objectives

The main objectives of this project were to:

1. Analyse sales revenue, discounts, refunds and profitability.
2. Identify sales trends and compare performance across different channels.
3. Evaluate marketing campaign performance and expenditure.
4. Explore customer demographics, acquisition and purchasing behaviour.
5. Analyse product performance, materials and sustainability-related information.
6. Review website traffic, visitors and shopping activity.
7. Create an interactive Power BI dashboard to communicate key business insights.
8. Provide recommendations based on the findings to support business decision-making.

---

## Tools & Technologies

| Tool | Purpose |
|---|---|
| SQL | Data querying, aggregation and analysis |
| SQLite | Database creation and management |
| DB Browser for SQLite | Managing database tables and executing SQL queries |
| Power BI Desktop | Dashboard development and data visualisation |
| Power Query | Data cleaning and transformation |
| DAX | Creating calculations and key performance indicators |
| GitHub | Project documentation and portfolio presentation |

---

## Dataset Overview

The project uses seven main data tables covering different areas of business operations.

| Table | Description |
|---|---|
| Customer_Data | Customer information, demographics, locations and signup details |
| Product_Data | Product names, categories, materials and sustainability ratings |
| Sales_Data | Order information, sales values, quantities, discounts and product costs |
| Returns_Data | Returned orders and refund amounts |
| Campaign_Data | Marketing campaign channels, spend, revenue, clicks and impressions |
| Business_Expenses | Business operating expenses and expenditure categories |
| Website_Analytics | Website sessions, visitors, traffic sources, devices and shopping activity |

These datasets were used to create a central SQLite database and support the subsequent analysis in Power BI.

---

## SQL Database Development

SQL was used to structure, query and analyse the business data.

The database contains seven main tables and seven analytical views. The views were created to provide reusable summaries and support analysis across different areas of the business.

### SQL Views

| SQL View | Purpose |
|---|---|
| Campaign_Performance | Analyses marketing campaign results |
| Channel_Performance | Compares sales performance across channels |
| Customer_Performance | Summarises customer purchasing activity |
| Monthly_Customer_Activity | Reviews monthly customer activity |
| Monthly_Financial_Summary | Summarises monthly revenue, expenses and profit |
| Product_Performance | Analyses product sales and performance |
| Website_Performance | Summarises website traffic and engagement |

### SQL Analysis Included

The SQL work involved:

- Creating and managing the SQLite database.
- Importing and organising the business datasets.
- Writing queries to aggregate sales and financial information.
- Calculating revenue, costs, refunds and profit.
- Analysing campaign and channel performance.
- Exploring customer and product activity.
- Creating views to simplify reporting and support further analysis.

The database provided the foundation for the Power BI reporting stage.

---

## Power BI Dashboard Development

An interactive Power BI dashboard was developed to present the results of the analysis.

The report is organised into six pages, each focusing on a different area of business performance.

### 1. Executive Overview

The Executive Overview provides a high-level summary of the organisation's performance during Q1 2026.

Key performance indicators include:

- Gross Sales
- Net Profit
- Total Orders
- Total Customers

The page also includes visualisations showing revenue performance, sales channels, monthly profitability and best-selling products.

**Purpose:** To provide a quick overview of the organisation's overall performance and highlight important business results.

### 2. Sales & Financial Performance

This page focuses on revenue, costs and profitability.

Analysis includes:

- Gross sales and net revenue
- Discounts and refunds
- Gross profit and net profit
- Revenue performance over time
- Operating expenses
- Sales performance by channel
- Profit compared with the quarterly target

**Purpose:** To understand the financial performance of the business, identify revenue trends and monitor profitability.

### 3. Marketing & Campaign Performance

This page explores marketing activity and campaign results.

Analysis includes:

- Total marketing spend
- Campaign revenue
- Revenue by marketing channel
- Campaign performance
- Impressions and clicks
- Campaign expenditure compared with recorded revenue

**Purpose:** To compare marketing activity and understand how recorded campaign performance varies across channels.

### 4. Customer Insights

This page explores customer demographics and purchasing behaviour.

Analysis includes:

- Total customers
- New and returning customers
- Customer age groups
- Customer locations
- Customer signup sources
- Customer acquisition trends

**Purpose:** To understand the customer base and identify patterns in customer acquisition and activity.

### 5. Product & Sustainability Performance

This page reviews product sales and sustainability-related information.

Analysis includes:

- Total products
- Units sold
- Product revenue
- Product costs
- Best-selling products
- Revenue by product category
- Product materials
- Sustainability ratings

**Purpose:** To understand product performance and explore the materials and sustainability information available in the product dataset.

### 6. Website Performance

This page examines website traffic and customer engagement.

Analysis includes:

- Total website sessions
- Total visitors
- Traffic sources
- Device usage
- Add-to-cart activity
- Checkout starts
- Website performance by traffic source

**Purpose:** To explore website engagement and identify areas of the online customer journey that may benefit from further investigation.

---

## Key Performance Indicators – Q1 2026

The following figures represent the results calculated from the project dataset.

| KPI | Result |
|---|---:|
| Gross Sales | £20,503.80 |
| Discounts | £1,226.19 |
| Net Revenue | £19,277.53 |
| Refunds | £1,058.19 |
| Gross Profit | £10,383.45 |
| Net Profit (Power BI) | £5,785.14 |
| Total Orders | 278 |
| Units Sold | 694 |
| Total Customers | 138 |
| Total Products | 12 |
| Returns | 15 |
| Marketing Spend | £2,107.16 |
| Campaign Revenue | Approximately £3,500 |

---

## Monthly Financial Performance

The monthly financial summary provides an overview of revenue, refunds, marketing expenditure, other expenses and net profit throughout the reporting period.

| Month | Net Revenue | Refunds | Marketing Expenses | Other Expenses | Net Profit |
|---|---:|---:|---:|---:|---:|
| January | £4,300.47 | £155.97 | £537.66 | £0.00 | £1,663.09 |
| February | £6,100.93 | £334.34 | £696.80 | £319.22 | £1,973.42 |
| March | £8,876.13 | £567.88 | £872.70 | £1,113.72 | £2,148.63 |

### Financial Observations

- March recorded the highest net revenue of the quarter at £8,876.13.
- Net revenue increased across all three months.
- Net profit also increased month by month.
- Refunds increased throughout the quarter alongside sales activity.
- Marketing expenditure was highest in March.
- January was below the illustrative monthly profit target, while February and March achieved their respective targets.

These results indicate improving revenue and profit performance across the reporting period.

---

## Key Business Insights

### 1. Sales Performance

The business recorded £20,503.80 in gross sales and £19,277.53 in net revenue during Q1 2026.

A total of 278 orders were recorded, with 694 units sold.

This provides a useful overview of sales activity and establishes a baseline for monitoring future performance.

### 2. Profitability

Gross profit was £10,383.45, while Power BI calculated net profit of £5,785.14.

Net profit increased throughout the quarter, with March recording the highest monthly result.

Monitoring costs, refunds and operating expenses alongside revenue will be important for understanding future profitability.

### 3. Customer Activity

The dataset contains 138 customers.

Customer information was used to explore age groups, locations, signup sources and customer types.

These insights can help the business better understand its customer base and consider opportunities to improve customer retention.

### 4. Marketing Performance

Marketing expenditure in the campaign dataset totalled £2,107.16, with approximately £3,500 in recorded campaign revenue.

Campaign performance was compared across channels to explore differences in recorded spend and revenue.

Further analysis would help establish which channels provide the strongest return and whether campaign activity contributes to additional sales.

### 5. Product Performance

The business sold 694 units across 12 products.

Product information was analysed to explore sales performance, product categories, materials and sustainability ratings.

This provides a foundation for identifying popular products and reviewing the product range.

### 6. Website Performance

Website analytics were used to explore sessions, visitors, traffic sources, devices and shopping activity.

This provides an overview of website engagement and helps identify areas of the online customer journey that may require further investigation.

---

## Business Recommendations

Based on the analysis, the following recommendations could support future business performance.

### 1. Continue Monitoring Revenue Growth

Net revenue increased throughout the quarter, with March recording the strongest result.

The business should continue monitoring monthly revenue and profit to identify trends and understand whether this growth continues.

### 2. Review Marketing Effectiveness

Campaign spend and recorded revenue should be reviewed regularly to understand differences in channel performance.

Further investigation into campaign attribution would help establish which marketing activities contribute to additional revenue.

### 3. Improve Customer Retention

Customer activity should be monitored to identify opportunities to encourage repeat purchases.

Potential strategies include targeted email campaigns, customer loyalty initiatives and personalised product recommendations.

### 4. Monitor Refunds and Returns

Refunds increased throughout the reporting period.

The business should investigate return reasons, product sizing, quality concerns and customer feedback to identify potential improvements.

### 5. Focus on Product Performance

Best-selling products and product categories should be monitored to help inform stock management and future product decisions.

Understanding which products generate the strongest revenue can also support decisions about the product range.

### 6. Improve Website Engagement

Website sessions, visitors, add-to-cart activity and checkout starts should be monitored together.

Further analysis of customer drop-off points could help identify opportunities to improve the online shopping experience.

### 7. Strengthen Sustainability Reporting

The business should continue collecting reliable information about product materials, sourcing and environmental impact.

Verified sustainability information would support more accurate reporting and help substantiate sustainability-related claims.

---

## Data Limitations & Considerations

The analysis should be interpreted with the following limitations in mind.

- **Confidentiality:** The organisation's identity and selected commercially sensitive details have been withheld or anonymised.
- **Customer demographics:** Age-group distributions were adjusted using simulated values for presentation purposes and should not be treated as verified demographic findings.
- **Customer locations:** Location distributions were adjusted and should not be interpreted as an exact representation of the organisation's actual customer distribution.
- **Website analytics:** Website records are illustrative and are not directly linked to individual sales orders. Website funnel measures should therefore be interpreted as indicative rather than confirmed conversion rates.
- **Campaign attribution:** Campaign attribution is limited and does not establish that marketing campaigns caused the recorded revenue.
- **Customer activity:** Monthly customer classifications may not fully account for customers whose purchasing history began before the reporting period.
- **Sustainability information:** Product materials and sustainability ratings are based on the available dataset and do not represent independently verified environmental certifications or measured environmental impacts.
- **Financial reconciliation:** The Power BI net profit calculation differs from the original SQL net profit result by £0.20. This small difference has been retained as a known reconciliation limitation.

These considerations are important when interpreting the dashboard and drawing conclusions from the analysis.

---

## Project Structure

The GitHub repository is organised to make the project files accessible and easy to navigate.

```text
Activewear-Brand-X/
│
├── README.md
│
├── Database/
│   ├── Activewear_Brand_X.db
│   ├── Activewear_Brand_X.sql
│   └── Activewear_Brand_X.sqbpro
│
├── Data/
│   ├── Business_Expenses.csv
│   ├── Campaign_Data.csv
│   ├── Customer_Data.csv
│   ├── Product_Data.csv
│   ├── Returns_Data.csv
│   ├── Sales_Data.csv
│   └── Website_Analytics.csv
│
└── PowerBI/
    └── Activewear_Brand_X_Dashboard.pbix
```

---

## Skills Demonstrated

This project demonstrates practical experience in:

- SQL querying and data analysis
- SQLite database creation and management
- Data extraction and organisation
- Data cleaning and transformation
- Power Query
- DAX calculations and measures
- Power BI dashboard development
- KPI development and reporting
- Financial and sales analysis
- Customer and marketing analysis
- Product performance analysis
- Data visualisation
- Business insight generation
- Data confidentiality and responsible reporting
- Communicating findings and recommendations

---

## Conclusion

This project demonstrates how SQL and Power BI can be used together to transform business data into meaningful insights.

By analysing sales, financial performance, marketing campaigns, customers, products and website activity, the project provides a broad overview of Activewear Brand X's performance during the first quarter of 2026.

The SQL database provides the foundation for structured analysis, while the Power BI dashboard presents the findings in an interactive and accessible format.

The analysis highlights opportunities to monitor revenue growth, improve profitability, understand customer behaviour, review marketing performance and strengthen website engagement.

Overall, the project demonstrates the value of data analytics in supporting business performance monitoring and informed decision-making while respecting the confidentiality of the organisation.

---

**Project type:** Business Intelligence & Data Analytics

**Reporting period:** January – March 2026

**Tools:** SQL, SQLite, Power BI, Power Query, DAX and GitHub

**Business name:** Anonymised for confidentiality purposes
