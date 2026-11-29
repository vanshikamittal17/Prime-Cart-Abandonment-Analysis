# 🛒 Prime Cart Abandonment Analysis
### E-commerce Data Analytics | SQL • Microsoft Excel • Business Insights

## 📌 Project Overview

Prime Cart Abandonment Analysis is an end-to-end data analytics project focused on understanding customer shopping behavior, identifying cart abandonment patterns, and evaluating potential revenue loss in an e-commerce environment.

The project analyzes shopping sessions to identify where customers drop off during the purchase journey, which customer segments have higher abandonment rates, and how businesses can prioritize opportunities to improve conversions.

Using SQL and Microsoft Excel, the project transforms raw session data into meaningful business insights through data cleaning, exploratory analysis, KPI calculations, customer segmentation, and an interactive dashboard.

## 🎯 Problem Statement

E-commerce platforms often experience cart abandonment when customers add products to their shopping carts but leave without completing their purchases.

However, without structured analysis, businesses may struggle to understand:

- At which stage of the purchase journey customers abandon their sessions.
- Whether Prime or Non-Prime customers have higher abandonment rates.
- How abandonment varies across devices and traffic sources.
- How much potential revenue is associated with abandoned carts.
- Which customer segments should be prioritized for recovery campaigns.

**Objective:** Analyze customer session data to identify the major causes and patterns of cart abandonment, quantify revenue at risk, and provide actionable recommendations to improve the overall purchase conversion rate.

## 📊 Dataset Information

- Dataset: Prime E-commerce Shopping Sessions
- Analysis Period: October 1–31, 2025
- Original Records: 1,000 sessions
- Records After Cleaning: 985 unique sessions
- Attributes: 10 columns
- Data Granularity: One row per shopping session

### Key Attributes

| Column | Description |
|---|---|
| Session_ID | Unique shopping session ID |
| User_ID | Customer identifier |
| Session_Date | Session date |
| Prime_Member_Status | Prime / Non-Prime |
| Device_Type | Device used |
| Traffic_Source | Customer acquisition source |
| Session_Duration_Mins | Session duration |
| Items_in_Cart | Number of items added |
| Total_Cart_Value | Total cart value (USD) |
| Drop_off_Stage | Last purchase funnel stage reached |

## 🛠️ Tools & Technologies

- **Microsoft Excel:** Data cleaning, data preparation, PivotTables, KPI calculations, data visualization, and dashboard creation.
- **SQL (SQLite):** Data querying, aggregation, filtering, conversion analysis, abandonment analysis, and customer segmentation.
- **DB Browser for SQLite:** Importing cleaned data and executing SQL queries.

## 🔍 Project Workflow & Approach

### 1. Data Cleaning & Preparation
- Reviewed the raw dataset for missing values, duplicate records, inconsistencies, and outliers.
- Removed 15 duplicate records, resulting in 985 unique sessions.
- Flagged missing and outlier cart values.
- Created calculated fields for funnel order, cart sessions, abandonment status, and customer segments.
- Maintained a Cleaning Log to document data preparation.

### 2. Exploratory Data Analysis (EDA)
Analyzed customer shopping sessions to understand:
- Purchase funnel performance.
- Customer conversion behavior.
- Cart abandonment patterns.
- Differences between Prime and Non-Prime members.
- Device-wise and traffic-source-wise performance.

### 3. SQL Analysis
Used SQL queries to calculate and investigate:
- Overall conversion rate.
- Session distribution across funnel stages.
- Cart abandonment rate by Prime membership.
- Device-wise abandonment rates.
- Traffic-source-wise abandonment rates.
- Revenue at risk.
- Customer value segments.

### 4. Customer Segmentation

Created rule-based customer segments using cart value and purchase behavior.

| Segment | Definition |
|---|---|
| Browsers | Sessions with zero cart items |
| Purchasers | Sessions ending in Success |
| Low-Value Abandoners | Abandoned carts below $50 |
| Mid-Value Abandoners | Abandoned carts from $50 to $149.99 |
| High-Value Abandoners | Abandoned carts of $150 or more |

### 5. Excel Dashboard Development

Developed an Excel dashboard to present key performance indicators and business insights.

**Key Dashboard Components:**
- Overall Conversion Rate
- Cart Abandonment Rate
- Revenue at Risk
- Average Abandoned Cart Value
- Purchase Funnel Analysis
- Abandonment Rate by Prime Status and Device
- Revenue at Risk by Traffic Source and Customer Segment

## 📈 Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Overall Conversion Rate | 33.7% |
| Cart Abandonment Rate | 50.3% |
| Revenue at Risk | $22,744 |
| Average Abandoned Cart Value | $71.07 |

## 💡 Key Business Insights

1. **Cart Abandonment:** 336 out of 668 cart sessions were abandoned, resulting in a 50.3% abandonment rate.

2. **Prime vs Non-Prime:** Non-Prime customers had a 61.5% abandonment rate compared to 43.2% for Prime members.

3. **Device Analysis:** Mobile App recorded the highest abandonment rate at 53.8%, while Desktop had the lowest at 43.6%.

4. **Traffic Source Analysis:** Affiliate traffic had the highest abandonment rate at 60%, whereas Social Media recorded the lowest at 40%.

5. **Revenue Analysis:** Approximately $22,744 in cart value was associated with abandoned carts having valid cart values.

6. **Customer Segmentation:** Mid-Value Abandoners accounted for approximately 59% of the identified revenue at risk.

7. **Session Duration:** Successful buyers spent an average of 16.9 minutes per session, compared to 10.9 minutes for abandoning customers.

## 🚀 Business Recommendations

**1. Improve Non-Prime Customer Conversion**

Prioritize Non-Prime customers through targeted Prime trial offers, particularly for higher-value carts and mobile app sessions.

**2. Optimize the Cart & Checkout Experience**

Simplify checkout steps, improve payment convenience, and introduce timely cart reminder notifications to reduce customer drop-offs.

**3. Prioritize High-Value Abandoned Carts**

Focus recovery campaigns on carts worth $50 or more, prioritizing Direct and Organic Search traffic to maximize potential revenue recovery.

## 📁 Project Deliverables

- Cleaned dataset with data preparation and cleaning documentation.
- SQL query file containing analytical queries.
- Includes raw and cleaned datasets, data cleaning log, individual analysis sheets, KPI calculations, PivotTable analysis, and the final interactive dashboard.
- Business summary containing key findings and actionable recommendations.

## 📌 Key Learnings

Through this project, I gained practical experience in:

- Data cleaning and preparation.
- Writing SQL queries for business analysis.
- Using aggregate functions and CASE statements.
- Analyzing customer conversion and abandonment patterns.
- Creating rule-based customer segments.
- Building Excel dashboards and interpreting KPIs.
- Translating analytical findings into business recommendations.

## 👩‍💻 Author

**Vanshika Mittal**

B.Tech | Aspiring Data Analyst

Skills: SQL | Microsoft Excel | Data Analysis | Data Visualization

---
## Dashboard Preview

![Prime Cart Abandonment Dashboard](Screenshot%202026-11-29%20174558.png)
*This project is an independent analytical case study based on an e-commerce shopping session dataset. It is not an official Amazon project and does not represent Amazon's internal business data.*
