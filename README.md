# Olist E-Commerce Analytics: Solving Customer Retention & Logistics Bottlenecks

**An end-to-end Data Warehouse (T-SQL Medallion Architecture) and 3-Page Power BI Case Study analyzing 98K+ orders and R$ 15.56M in revenue to uncover why 96.92% of active customers never return.**

**Tech Stack:** `SQL Server (T-SQL)` • `Power BI Desktop` • `Power Query (M)` • `DAX` • `Medallion Architecture` • `dbdiagram.io`

---

## 1. Executive Summary & Business Problem

Between 2016 and 2018, Olist scaled rapidly from **R$ 50.77K** to **R$ 15.56M** in recognized revenue with a **97.0%** order fulfillment rate. On the surface, the marketplace looks strong. However, connecting financial performance with customer behavior and delivery data reveals a major growth trap: out of **96K total unique registered customers** (**95K / 94,540** who placed valid recognized orders), **96.92% never place a second order** (repeat purchase rate is just **3.08%**).

**Core Business Question1:**  
How are delivery delays, freight costs relative to order value, and seller-to-customer distance associated with customer review scores across product categories and Brazilian states in the Olist marketplace?

**Core Business Question2:** 
*How can Olist stop losing first-time buyers and turn one-time transactions into repeat revenue across Brazil's diverse regions?*

## 2. Data Engineering & Warehouse Architecture

To prepare the raw Brazilian E-Commerce dataset (9 relational CSV tables) for analysis, I built a structured **Medallion Architecture** data warehouse in SQL Server before modeling it in Power BI (documented in `Dashboards/olist_data_modeling.md`):

* **Bronze Layer (`SQL_scripts/`):** Ingested raw tables (`orders`, `order_items`, `customers`, `sellers`, `products`, `reviews`, `payments`, `geolocation`, `category_translation`) with exact data types and schema validation.
* **Silver Layer (`SQL_scripts/`):** Standardized timestamps, deduplicated geolocation coordinates, translated product categories into English, and handled null delivery dates.
* **Gold Layer (`SQL_scripts/`):** Built an analytics-ready Star/Galaxy schema featuring custom business metrics—including **Haversine seller-to-customer distance (km)**, **Freight Cost Ratios**, **Delivery SLA Status (Early / On-Time / Delay)**, and **Customer Lifetime Value (CLV)**.
* **Quality Assurance (`tests/`):** Added SQL validation scripts to verify row counts, primary key uniqueness, and revenue reconciliation between SQL and Power BI.

<img width="882" height="797" alt="image" src="https://github.com/user-attachments/assets/bdaebc40-d183-4fca-8f70-12b70b900f9a" />

Note: Data Model Architecture

* **Schema Type:** Galaxy Schema (Fact Constellation) — **4 Fact Tables** + **4 Dimension Tables**
* **Relationship Pattern:** Single-directional `1:*` (One-to-Many) using surrogate keys (`_key`)

> **Why `gold fact_orders` connects to other Fact tables:**  
> Because `fact_orders` has a strict **1-row-per-order** grain (`order_id`/`order_key` is unique), it acts structurally like a dimension on the **`1`** side of `1:*` relationships. However, since it stores transactional timestamps and numeric delivery metrics (`approval_delay_hours`, `delivery_variance_days`), it is modeled as a **Fact table**.

## 3. Interactive Power BI Dashboard Overview

The Power BI report (`Dashboards/power_bi(.pbix)/`) and exported reports (`Dashboards/reports/`) tell a connected 3-page story—moving from high-level revenue down to customer behavior and root-cause logistics:

### Page 1: Executive Summary

<img width="1642" height="961" alt="image" src="https://github.com/user-attachments/assets/af78f49d-f61f-48e6-8731-73df325e6428" />





* **Key Takeaway:** Revenue reached **R$ 15.56M** (**R$ 3.89M** est. profit at 25% margin) across **98K orders**. The **Southeast** drives **64.4% (R$ 10.03M)** of sales, and **Health & Beauty** became the #1 category in 2018 (**10.26%** share).

### Page 2: Customer Analysis

<img width="1641" height="950" alt="image" src="https://github.com/user-attachments/assets/897314dd-1779-4f87-8004-6860186220df" />





* **Key Takeaway:** Out of **96K total unique customers** (**95K / 94,540** placing valid recognized orders), overall CLV is **R$ 164.57** and repeat rate dropped from **2.84% (2017)** to **2.19% (2018)**. While the Southeast brings volume (**65K buyers**), **North (R$ 229.31)** and **Northeast (R$ 206.13)** buyers spend up to **48% more per person** by bundling items.

### Page 3: Reviews, Delivery Speed & Freight Impact

<img width="1642" height="947" alt="image" src="https://github.com/user-attachments/assets/4703cbf0-0e39-46ea-93e1-94b8e55b9114" />



* **Key Takeaway:** Overall CSAT is **77.73%** (**56K** 5-star reviews), but **Late Delivery Impact** on bad reviews spiked from **23.03% (2017)** to **31.19% (2018)**. Remote routes (>1,500 km) take **3× longer** (**20.5 vs. 7.5 days**) and carry a **45%+ freight ratio**.

* > **Currency & Data Integrity Note:** All monetary metrics across the SQL Server data warehouse and Power BI dashboard are standardized in **Brazilian Real (`R$` / BRL)** to preserve source-level accuracy without artificial currency conversion. End-to-end reconciliation was enforced from the Bronze/Silver/Gold layers through to DAX measures so every KPI card, axis, and table matches the underlying transactional records.

---

## 4. 11 Critical Business Questions & Data Proof

| # | Critical Question | What the Data Says | Exact Proof (Source) |
| :--- | :--- | :--- | :--- |
| **1** | **Is growth driven by loyal buyers or new acquisition?** | Almost all growth comes from one-time buyers; retention is declining. | Revenue grew **R$ 7.04M → R$ 8.47M** *(Page 1)*, while across **96K unique / 95K ordering customers**, repeat rate fell **2.84% → 2.19%** and CLV stayed flat at **R$ 164.57** *(Page 2)*. |
| **2** | **Which region brings volume vs. higher spend per buyer?** | Southeast brings the crowd; distant buyers bundle larger baskets to offset shipping. | **Southeast** = **64.4% revenue (R$ 10.03M)** & **R$ 154.87 CLV**; **North** = **R$ 229.31 CLV** (+48%) & **Northeast** = **R$ 206.13 CLV** *(Pages 1 & 2)*. |
| **3** | **Which categories and payment methods dominate?** | Top categories and credit cards carry the majority of marketplace volume. | Top 10 categories drive **62.30%** of revenue *(Page 1)*; **Health & Beauty** leads (**R$ 1.42M**), and **Credit Cards** cover **70.6%–75.4%** of payments *(Page 2)*. |
| **4** | **Why did bad review pressure rise in 2018?** | Olist delivered more orders overall, but missed promised delivery dates more often. | Delivered rate rose **97.3% → 98.1%** *(Page 1)*, yet **Late Delivery Impact** on negative reviews jumped **23.03% → 31.19%** *(Page 3)*. |
| **5** | **Does "On-Time" delivery earn 5 stars, or must it be "Early"?** | Simply meeting the deadline isn't enough—arriving early drives 5-star ratings. | **96.7%** of 5-star reviews (**54,536 / 56,415**) arrived **Early** vs. **643** On-Time; **5,401** late orders got 1–2 stars *(SQL Q1)* and angry buyers replied in **1.61 days** *(Page 3)*. |
| **6** | **Does high shipping cost alone cause 1-star reviews?** | No. Buyers accept high freight if fast, but punish expensive orders that arrive late. | **Above-Avg Freight** earned **14,240** 5-star vs. **3,308** low scores when on time/early, but flipped to **1,764 low vs. 375 5-star** when delayed *(SQL Q4)*. |
| **7** | **How does distance hurt remote customers?** | Long-haul routes punish Olist's highest-CLV buyers with slow transit and heavy fees. | **Local (0–250 km) → Remote (>1,500 km)** triples transit (**7.5 → 20.5 days**), pushes freight to **R$ 37–R$ 52 (45%+ ratio)**, and cuts ratings **4.24 → 3.93** *(Page 3 & SQL Q5)*. |
| **8** | **Which regions suffer the widest satisfaction gap?** | Buyers outside Southeast/South experience noticeably worse fulfillment reliability. | **Southeast** earns **59.8%** 5-star reviews (**13.7%** low scores), while **Northeast** drops to **51.5%** 5-star (**18.4%** low scores) *(SQL Q3)*. |
| **9** | **When did Olist's delivery network break down hardest?** | Post-Black Friday volume in Q4 2017 overloaded carriers in Q1 2018 across Brazil. | After the **Nov 2017 spike (R$ 1.16M)** *(Page 1)*, **Q1 2018** late deliveries hit **19.17%** in North (rating fell to **3.49**) and **21.17%** in Northeast (**3.64**) *(SQL Q6)*. |
| **10** | **Did higher freight prices in mid-2018 block recovery?** | No. Fixing delivery delays restored ratings even as shipping prices increased. | From **Q1 to Q3 2018**, North freight rose **R$ 41.39 → R$ 48.86**, but cutting delays (**19.17% → 3.05%**) lifted ratings from **3.49 to 4.37** *(SQL Q6)*. |
| **11** | **Do late first-order deliveries or high freight costs explain why ~97% never reorder?** | No. First-order delays and shipping fees are nearly identical across one-time and repeat buyers, likely pointing instead to marketplace channel structure. | Late 1st delivery = **7.90%** (One-Time: **7,084 / 89,619**) vs. **6.64%** (Repeat: **183 / 2,757**); median 1st-order freight = **R$ 17.20** (**22.44%** ratio) vs. **R$ 16.79** (**23.25%** ratio) |


---

## 5. How the Insights Connect & Strategic Recommendations

* **The Cross-Page Connection:** **Page 1** shows strong sales growth (**R$ 15.56M**) and seasonal surges (Nov 2017 & May 2018). **Page 2** exposes a **96.92% churn rate** across **95K active ordering buyers** (out of **96K total unique customers**) and reveals that Olist's highest-spending buyers live in the **North/Northeast (R$ 229 / R$ 206 CLV)**. **Page 3 & SQL** prove *why* retention is stuck: peak volume caused **Q1 2018 delivery delays**, while remote buyers face **20.5-day waits** and **45%+ freight cost ratios**.

### Actionable Recommendations
1. **Dynamic Peak SLA Buffers (Fixes Q4/Q1 Delay Crashes):** Add 3–5 buffer days to estimated delivery dates during peak months (Nov–Feb and May) and audit underperforming carriers to protect Olist's **54,536-order "early delivery" trust driver**.
2. **Remote Freight Cap Above R$ 200 (Unlocks North/Northeast Retention):** Offer capped or free shipping on baskets over **R$ 200** in the North and Northeast (funded by high-margin categories like **Health & Beauty**) to reduce their **45%+ freight burden**.
3. **Post-5-Star Credit Card Re-Engagement (Lifts Repeat Rate from 3.08% to 6%+):** Trigger an automated 7-day post-delivery cashback or installment offer (leveraging **70%+ Credit Card** usage) to customers who received an **Early 5-star delivery**, converting happy one-time buyers into repeat customers.

---

## 6. Repository Structure

* **`Dashboards/`**
  * **`power_bi(.pbix)/`** — Interactive Power BI Desktop (`.pbix`) source file
  * **`reports/`** — Exported PDF / static analytical reports
  * **`dax.md`** — Complete documentation of custom DAX measures
  * **`olist_data_modeling.md`** — Star/Galaxy schema & data modeling documentation
* **`Data_analysis_SQL/`** — Business diagnostic SQL queries with outputs in Markdown
* **`EDA/`** — Exploratory Data Analysis SQL scripts with outputs
* **`Key_Insights/`** — Individual page insights & combined case study synthesis
* **`Problem_statements/`** — Core problem statement, 6 business questions & outputs
* **`SQL_scripts/`** — T-SQL Medallion Architecture scripts (Bronze, Silver, Gold)
* **`dataset/`** — Raw Olist Brazilian E-Commerce CSV files
* **`docs/`** — Architecture diagrams, ERD schema, and dashboard screenshots
* **`tests/`** — Data quality & reconciliation validation scripts
* **`README.md`** — Project documentation and executive case study

## 7. Tools & Technologies

- **SQL Server (T-SQL):** End-to-end Medallion Architecture (`Bronze`, `Silver`, `Gold`), data type validation, geolocation deduplication, Haversine distance calculations (`km`), CTEs, window functions, and SQL-to-Power BI reconciliation scripts.
- **Power BI Desktop & DAX:** Galaxy Schema data modeling (4 Fact and 4 Dimension tables with `1:*` single-directional relationships), Power Query (`M`), custom DAX measures (CSAT %, Late Delivery Impact, CLV, Repeat Purchase Rate), and interactive 3-page report design.
- **Microsoft Excel:** Initial CSV data exploration, schema inspection, and summary metric cross-verification.
- **AI Tools:** Used as a workflow collaborator for brainstorming analytical ideas, optimizing DAX formulas, structuring Markdown documentation, and refining business storytelling.

---

## 8. Contact & Feedback

**Vijay Utnoori**  
Aspiring Data Analyst | Excel • SQL • Power BI • Python • ML  
- **Location:** Hyderabad, Telangana, India  
- **LinkedIn:** https://www.linkedin.com/in/vijay-utnoori/  
- **GitHub:** https://github.com/VijayUtnoori/  
- **Email:** vijayutnoori2007@gmail.com  

> **Feedback Welcome:** I am always looking to improve my data modeling, SQL optimization, and dashboard storytelling. If you spot any area where this analysis or dashboard design could be stronger, please feel free to open an issue or reach out directly!

Thank You



