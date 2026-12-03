# Page 2: Customer Behavior, Geography & Retention

**TL;DR:** Olist scaled its active buyer base from **313** in 2016 to **51K** in 2018 while maintaining a remarkably consistent Customer Lifetime Value (**R$ 162.20 → R$ 163.45**). While the **Southeast** drives volume (**~63.4%** revenue share), **Northern** buyers consistently post **40%–60% higher CLV** due to larger basket sizes—though overall repeat purchase rates remain low (**peaking at 2.84% in 2017 before dipping to 2.19% in 2018**).

### Data Scope & Assumptions
* **Unique Customer Identification:** Calculated using `customer_unique_id` (rather than transaction-level `customer_id`) to accurately track repeat purchases across separate orders.
* **Customer Lifetime Value (CLV):** Defined as average recognized revenue generated per unique active customer within the selected period (`Recognized Revenue ÷ Unique Customers`).
* **Payment Value Tiering:** Transaction payments are segmented into three brackets:
  * **High Value:** `≥ R$ 1,000`
  * **Medium Value:** `R$ 500 – R$ 999.99`
  * **Low Value:** `< R$ 500`
* **Dynamic Regional Hierarchy:** States are mapped to Brazil's 5 macro-regions (`Southeast, South, Northeast, Central-West, North`) with interactive cross-filtering enabled so selecting any region dynamically filters the top 4–5 contributing states within that region.

---

### Year-over-Year Customer & Retention Trajectory

| Metric / Dimension | 2016 (Launch) | 2017 (Scale-Up) | 2018 (Jan–Sep Peak) | Key Trend / Takeaway |
| :--- | :--- | :--- | :--- | :--- |
| **Unique Customers** | 313 | 43K | 51K | **163× buyer expansion** from 2016 to 2018 |
| **Overall CLV** | R$ 162.20 | R$ 163.36 | R$ 163.45 | **Flat per-buyer spend** (~R$ 163 across all years) |
| **Repeat Purchase Rate** | 0.96% | 2.84% | 2.19% | Peaked in 2017; **softened by 65 bps** in 2018 |
| **Southeast CLV / Share** | R$ 152.31 (60.0%) | R$ 154.15 (63.44%) | R$ 163.39 (63.44%) | High volume, lower-to-mid ticket baskets |
| **North CLV** | R$ 248.06 (6 buyers) | R$ 221.18 (1K buyers) | R$ 233.56 (1K buyers) | **43%–63% higher CLV** than Southeast buyers |

---

### Key Analytical Insights

* **The Volume vs. Value Regional Split (Southeast vs. North):**
  * **Southeast = High-Frequency Mass Market:** Anchored by **São Paulo** (R$ 2.46M in 2017; R$ 133.69 CLV in 2016) and **Rio de Janeiro** (R$ 1.03M in 2017), the Southeast generates **63.44%** of marketplace revenue in both 2017 and 2018, driven by high order density in *Bed, Bath & Table*, *Sports & Leisure*, and *Health & Beauty*.
  * **North & Northeast = High-Ticket Underserved Markets:** Despite having ~1K buyers per year in 2017–2018, **North** customers (led by states like *Pará* and *Roraima* in 2016) posted a CLV of **R$ 221.18** (2017) and **R$ 233.56** (2018)—alongside **R$ 209.20** in the **Northeast** (2018). Customers outside the Southeast buy less frequently due to higher shipping friction, so they consolidate purchases into higher-value electronics, telephony, and home items.
* **Chronic Low Retention & 2018 Repeat Rate Dip:** Olist operates primarily as a transactional acquisition engine rather than a retention-led marketplace. After climbing from **0.96%** (2016) to **2.84%** (2017), the repeat purchase rate dipped to **2.19%** in 2018—signaling that rapid top-of-funnel customer acquisition outpaced post-purchase loyalty.
* **Credit Cards Unlock High-Ticket Conversions:** Payment behavior is heavily bifurcated by order size. While **Low-Value (`< R$ 500`)** and **Medium-Value (`R$ 500–999`)** transactions rely on a mix of **Credit Card** (72.9% in low-tier) and **Boleto / Bank Slip** (21.9% in low-tier; 40% in mid-tier), **High-Value (`≥ R$ 1,000`)** purchases are **100% Credit Card-driven**—reflecting Brazilian consumers' reliance on credit card installment plans (*parcelamento*) for big-ticket orders.





<img width="1467" height="797" alt="image" src="https://github.com/user-attachments/assets/75baba9c-5cad-460e-88ff-0e42da271c67" />

