# Power BI DAX Documentation

## Page 1: Marketplace Summary

| Measure / Parameter | Business Purpose | DAX Formula |
| :--- | :--- | :--- |
| **Active Customers** | Count unique ordering customers | `Active Customers = CALCULATE(DISTINCTCOUNT('gold dim_customers'[customer_unique_id]), 'gold fact_orders')` |
| **Active Seller Count** | Count unique active sellers | `Active Seller Count = CALCULATE(DISTINCTCOUNT('gold dim_sellers'[seller_key]), 'gold fact_order_items')` |
| **Est.Profit** | Estimate profit using margin parameter | `Est.Profit = [Total Revenue] * 'Assumed Margin %'[Assumed Margin % Value]` |
| **Total Order Placed** | Count total orders placed | `Total Order Placed = DISTINCTCOUNT('gold fact_orders'[order_key])` |
| **Total Revenue** | Sum valid non-canceled revenue | `Total Revenue = CALCULATE(SUM('gold fact_order_items'[total_item_value]), KEEPFILTERS(NOT('gold fact_orders'[order_status] IN {"canceled", "unavailable"})))` |
| **CY Rev Share** | Calculate current year revenue share | `CY Rev Share = DIVIDE([Total Revenue], 'All Measures'[All Sales])` |
| **Order Count By Products** | Count orders containing products | `Order Count By Products = DISTINCTCOUNT('gold fact_order_items'[order_id])` |
| **PY Rev Share%** | Calculate prior year category share | `PY Rev Share% = VAR PY_All_Sales = CALCULATE([PY Total Revenue], ALL('gold dim_products')) RETURN DIVIDE([PY Total Revenue], PY_All_Sales)` |

---

## Page 2: Customer Analysis

| Measure / Parameter | Business Purpose | DAX Formula |
| :--- | :--- | :--- |
| **CLV** | Calculate average revenue per customer | `CLV = DIVIDE([Total Revenue], [Active Customers])` |
| **Repeat Purchase Rate %** | Calculate % of returning customers | `Repeat Purchase Rate % = VAR CustomerOrders = ADDCOLUMNS(VALUES('gold dim_customers'[customer_unique_id]), "ordercount", [Total Order Placed]) VAR RepeatCustomers = COUNTROWS(FILTER(CustomerOrders, [ordercount] > 1)) RETURN DIVIDE(RepeatCustomers, [Active Customers])` |
| **SouthEast Region Revenue Share %** | Calculate Southeast region revenue share | `SouthEast Region Revenue Share % = DIVIDE(CALCULATE([Total Revenue], 'gold dim_customers'[customer_region] = "Southeast"), CALCULATE([Total Revenue], REMOVEFILTERS('gold dim_customers'[customer_region], 'gold dim_customers'[customer_state])))` |
| **Revenue per bayer** | Calculate revenue per item-level buyer | `Revenue per bayer = DIVIDE([Total Revenue], [Customer(Item Level)])` |
| **Customer(Item Level)** | Count unique buyers at item grain | `Customer(Item Level) = CALCULATE(DISTINCTCOUNT('gold dim_customers'[customer_unique_id]), CROSSFILTER('gold fact_order_items'[order_key], 'gold fact_orders'[order_key], Both), CROSSFILTER('gold fact_orders'[customer_key], 'gold dim_customers'[customer_key], Both))` |
| **Category Customer Share %** | Calculate % of buyers per category | `Category Customer Share % = DIVIDE([Customer(Item Level)], CALCULATE([Customer(Item Level)], ALL('gold dim_products')))` |
| **Unique Customer (Payments)** | Count unique paying customers | `Unique Customer (Payments) = CALCULATE(DISTINCTCOUNT('gold dim_customers'[customer_unique_id]), 'gold fact_payments')` |

---

## Page 3: Delivery & Customer Satisfaction

| Measure / Parameter | Business Purpose | DAX Formula |
| :--- | :--- | :--- |
| **Overall CSAT %** | Calculate % of 4 & 5-star reviews | `Overall CSAT % = DIVIDE(CALCULATE([Review count], 'gold fact_reviews'[review_score] IN {4, 5}), CALCULATE([Review count], REMOVEFILTERS('gold fact_reviews'[review_score])))` |
| **Low Review %** | Calculate % of 1 & 2-star reviews | `Low Review % = DIVIDE([Review Count 1 & 2], CALCULATE([Review count], REMOVEFILTERS('gold fact_reviews'[review_score])))` |
| **Late Delivery Impact %** | Calculate % of bad reviews from late deliveries | `Late Delivery Impact % = DIVIDE(CALCULATE([Review count], KEEPFILTERS('gold fact_reviews'[review_score] IN {1,2}), 'gold fact_orders'[deliverd_status]="Late"), CALCULATE([Review count], 'gold fact_reviews'[review_score] IN {1,2}))` |
| **Avg. Survey Response Days** | Calculate average days to respond to reviews | `Avg. Survey Response Days = AVERAGE('gold fact_reviews'[replay_days])` |
| **5 Star Review Count** | Count total 5-star reviews | `5 Star Review Count = CALCULATE(COUNT('gold fact_reviews'[review_score]), 'gold fact_reviews'[review_score]=5)` |
| **Review count** | Count total reviews submitted | `Review count = COUNT('gold fact_reviews'[review_score])` |
| **deliverd_status** | Categorize order delivery timeliness | `deliverd_status = SWITCH(TRUE(), ISBLANK('gold fact_orders'[delivery_variance_days]), "Not Delivered", 'gold fact_orders'[delivery_variance_days]>=0, "On-Time / Early", "Late")` |
| **Avg Freight Cost** | Calculate average freight cost per order | `Avg Freight Cost = CALCULATE(DIVIDE(SUM('gold fact_order_items'[freight_value]), DISTINCTCOUNT('gold fact_order_items'[order_key])), CROSSFILTER('gold fact_reviews'[order_key], 'gold fact_orders'[order_key], Both))` |
| **Avg Freight Ratio %** | Calculate average freight-to-price ratio | `Avg Freight Ratio % = CALCULATE(AVERAGE('gold fact_order_items'[freight_ratio_pct]), CROSSFILTER('gold fact_reviews'[order_key], 'gold fact_orders'[order_key], Both))` |
| **Avg delivery days** | Calculate average days to deliver orders | `Avg delivery days = CALCULATE('All Measures'[Avg. Delivered Days], CROSSFILTER('gold fact_order_items'[order_key], 'gold fact_orders'[order_key], Both))` |
| **CSAT %** | Calculate CSAT % at item grain | `CSAT % = CALCULATE([Overall CSAT %], CROSSFILTER('gold fact_order_items'[order_key], 'gold fact_orders'[order_key], Both))` |
