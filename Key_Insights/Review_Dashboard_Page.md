# Page 3: Customer Reviews, Delivery Speed & Freight Impact

**TL;DR:** Across 2016–2018, Olist achieved a **77.73% CSAT** (4-star + 5-star reviews) with **56K 5-star ratings**, improving sharply after its 2016 launch (**64.84% CSAT**). However, **late deliveries** (driving **27.41%** of negative reviews overall and spiking to **31.19%** in 2018) and **high shipping costs on remote orders** (nearly **3× slower delivery** and **45%+ freight cost ratio**) are the biggest drivers of 1-star dissatisfaction.

### Data Scope & Assumptions
* **CSAT & Low Review Definitions:** **CSAT %** measures the share of positive reviews (`4-star + 5-star`); **Low Review %** captures dissatisfied ratings (`1-star + 2-star`).
* **Delivery Status Logic:** Orders are classified as **On-Time/Early** (`delivered_date ≤ estimated_date`), **Late** (`delivered_date > estimated_date`), or **Not Delivered** (in-transit/canceled/missing delivery timestamp).
* **Freight Cost Ratio:** Defined as `Freight Value ÷ Total Order Value` to measure how heavily shipping fees weigh on the customer's total spend.
* **Distance Tiers:** Seller-to-customer routes are grouped into 4 distance tiers: **Local, Regional, Long Distance, and Remote**.

---

### Performance Snapshot (2016–2018)

| Metric | 2016 | 2017 | 2018 (Jan–Sep) | Overall (3 Years) |
| :--- | :--- | :--- | :--- | :--- |
| **Overall CSAT (4★–5★)** | 64.84% | 78.01% | 77.58% | **77.73%** |
| **Low Review Rate (1★–2★)** | 28.39% | 13.52% | 14.33% | **14.01%** |
| **Late Delivery Impact** | 0.0% *(51.3% undelivered)* | 23.03% | 31.19% | **27.41%** |
| **Avg. Survey Response** | 7.75 days | 2.84 days | 2.32 days | **2.57 days** |
| **5-Star Reviews** | 151 (48.71%) | 26K (58.05%) | 31K (58.53%) | **56K (58.28%)** |

---

### Key Insights

* **On-Time Delivery Directly Controls Star Ratings:** Overall, **97.81%** of 5-star orders arrived on time or early, compared to just **55.22%** of 1-star orders (**30.35% late** and **14.43% not delivered**). While 2016 low ratings were caused by unfulfilled launch orders (**51.25% not delivered** on 1-star), 2018 saw late-delivery pressure rise—pushing **Late Delivery Impact** up from **23.03%** (2017) to **31.19%** (2018). When late deliveries happen, angry customers reply faster (**1.61 days** vs. **2.57 days** average).
* **Distance Triples Delivery Time & Cuts CSAT:** Shipping from **Local** to **Remote** destinations nearly triples average transit time (**7.5 days → 20.5 days**) and drops CSAT by nearly **8 percentage points** (**81.00% → 73.24%**). Even local orders that suffer unexpected delays (20.6-day transit in 2018) trigger severe 1-star backlash.
* **High Freight Cost Ratios Trigger 1-Star Backlash:** Customers paying a high shipping share relative to item price rate orders much harsher. Overall, the **freight cost ratio** peaks at **35.4%** on 1-star reviews (avg. freight **R$ 30** on-time) versus **31.9%** on 4-star and lower on 5-star (**R$ 22** on-time). On **Remote** routes, shipping fees jump to **R$ 37–R$ 52** (**45%+ freight ratio**), squeezing customer satisfaction even when packages arrive on time.


<img width="1917" height="957" alt="image" src="https://github.com/user-attachments/assets/642f9399-b375-4cc6-b452-4b1f0804d8e9" />

