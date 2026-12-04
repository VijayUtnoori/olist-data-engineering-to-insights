# Olist E-Commerce Case Study: Why Customers Don't Come Back (And How to Fix It)

**Project Goal:** Connect sales, customer behavior, and delivery/review data across a 3-page Power BI dashboard and 6 SQL queries to find what is blocking Olist's long-term growth.

---

### The Core Problem
Olist grew fast to **R$ 15.56M** in revenue and delivered **97.0%** of its **98K orders**. On the surface, everything looks great. But when I linked the 3 dashboard pages together, I found a big leak: **96.92% of customers never order a second time** (only **3.08%** repeat rate). 

---

### 10 Key Questions & Data Proof (Where Every Number Comes From)

**1. Is Olist keeping its customers or just finding new ones?**
* **What the data says:** Almost all growth comes from first-time buyers, not loyal customers.
* **Proof:** Revenue grew from **R$ 7.04M (2017)** to **R$ 8.47M (2018)** *(Page 1:Summary)*, but the repeat purchase rate actually fell from **2.84% to 2.19%**, keeping CLV stuck at **R$ 164.57** *(Page 2: Customer Analysis)*.

**2. Which region brings the most orders vs. which region spends more per person?**
* **What the data says:** The Southeast brings the crowd, while distant North/Northeast buyers spend up to 48% more per person by bundling items to save on shipping.
* **Proof:** **Southeast** makes up **64.4% of revenue (R$ 10.03M)** with **65K buyers** (CLV **R$ 154.87**), while **North** buyers spend **R$ 229.31** and **Northeast** buyers spend **R$ 206.13** *(Page 1 & Page 2: Regional Performance)*.

**3. Which products and payment methods matter most?**
* **What the data says:** A few top categories and credit card payments carry most of the business.
* **Proof:** Top 10 categories bring **62.30%** of revenue *(Page 1)* and **63.44%** of buyers *(Page 2)*. **Health & Beauty** is #1 (**R$ 1.42M**, **R$ 165.98** spend/buyer), and **Credit Cards** cover **70.64%–75.38%** of all payments *(Page 2: Category & Payment Breakdown)*.

**4. Why did bad reviews rise in 2018 even though total deliveries improved?**
* **What the data says:** Olist delivered more orders in 2018, but missed its promised delivery dates more often.
* **Proof:** Total delivered orders rose from **97.3% (2017)** to **98.1% (2018)** *(Page 1)*, yet **Late Delivery Impact** on bad reviews jumped from **23.03% to 31.19%** *(Page 3: Reviews & Delivery)*.

**5. Does arriving "on time" make customers happy, or do they expect "early" delivery?**
* **What the data says:** Just meeting the deadline is not enough—arriving early is what earns 5-star reviews.
* **Proof:** Out of **56,415** 5-star reviews, **54,536 (96.7%)** arrived **Early** and only **643** arrived On Time. Meanwhile, **5,401** delayed orders got 1–2 stars *(SQL Problem-Query Q1)*, and angry buyers left reviews faster (**1.61 days** vs. **2.57 days** normal) *(Page 3)*.

**6. Do high shipping charges cause 1-star reviews on their own?**
* **What the data says:** No. Customers accept high shipping fees if the order arrives fast, but get angry when an expensive shipment arrives late.
* **Proof:** Orders with **Above-Average Freight** still got **14,240** 5-star reviews (vs. **3,308** low scores) when delivered on time/early. When those same expensive orders were **Delayed**, low scores jumped to **1,764** vs. only **375** 5-star reviews *(SQL Problem-Query Q4 & Q2)*.

**7. How does distance hurt remote customers?**
* **What the data says:** Long-distance shipping makes Olist's highest-spending buyers wait 3× longer and pay nearly half their order value in freight.
* **Proof:** Moving from **Local (0–250 km)** to **Remote (>1,500 km)** increases transit time from **7.5 to 20.5 days**, pushes freight to **R$ 37–R$ 52 (45%+ freight ratio)**, and drops average ratings from **4.24 to 3.93** *(Page 3: Distance Tiers & SQL Problem-Query Q5)*.

**8. Which region gets the worst delivery and review experience?**
* **What the data says:** Buyers outside the Southeast/South face much higher delay rates and lower satisfaction.
* **Proof:** In the **Southeast**, **59.8%** of reviews are 5-star (**39,373 / 65,863**) and only **13.7%** are low scores. In the **Northeast**, 5-star reviews drop to **51.5%** (**4,731 / 9,192**) and low scores rise to **18.4%** *(SQL Problem-Query Q3)*.

**9. When did Olist's delivery system struggle the most?**
* **What the data says:** After the Nov 2017 Black Friday rush, delivery networks got overloaded in Q1 2018, causing ratings to crash across Brazil.
* **Proof:** Following the **Nov 2017 spike (R$ 1.16M)** *(Page 1)*, **Q1 2018** late deliveries hit **19.17%** in the North (rating dropped `-0.45` to **3.49**) and **21.17%** in the Northeast (rating fell to **3.64**) *(SQL Problem-Query Q6)*.

**10. Did higher shipping prices in mid-2018 stop ratings from recovering?**
* **What the data says:** No. Once Olist fixed the delivery delays in Q2–Q3 2018, ratings bounced right back even though shipping fees went up.
* **Proof:** From **Q1 to Q3 2018**, North freight rose from **R$ 41.39 to R$ 48.86**, but cutting delays from **19.17% to 3.05%** pushed the North's average rating up from **3.49 to 4.37** *(SQL Problem-Query Q6)*.

---

### How the 3 Dashboards Connect
* **Page 1 (Summary)** shows strong sales growth (**R$ 15.56M**) and peak spikes (Nov 2017 & May 2018).
* **Page 2 (Customers)** shows that buyers aren't returning (**3.08%** repeat rate), and our highest-CLV customers live in the **North/Northeast (R$ 229 / R$ 206)**.
* **Page 3 + SQL (Reviews & Logistics)** explains *why*: peak sales caused **Q1 2018 delivery delays**, and remote buyers get hit with **20.5-day waits** and **45%+ freight costs**.

---

### 3 Simple Actions to Solve the Problem

1. **Add Buffer Days During Busy Months:** Add 3–5 extra days to estimated delivery dates during November–February and May so holiday rushes don't turn into Q1 2018-style late-delivery crashes.
2. **Cap Shipping Fees on Big Remote Orders:** Offer free or capped shipping on orders over **R$ 200** in the North and Northeast (using margins from **Health & Beauty**) so high-CLV buyers aren't punished by **45%+ freight ratios**.
3. **Send a 7-Day Repeat Offer After 5-Star Deliveries:** Target the **54,536 customers** who received an early 5-star delivery with a quick credit card cashback or installment deal to lift the repeat rate from **3.08% toward 6%**.
