**Questions:**
Q1) How does customer satisfaction differ between orders delivered early, on time, and late?

**Output:**
| score_status | Early | On time | Delay |
| :--- | :--- | :--- | :--- |
| Excellent_score | 54536 | 643 | 1236 |
| Average_score | 24755 | 476 | 1595 |
| Low_score | 8003 | 156 | 5401 |

**Key insights:**
Early deliveries overwhelmingly earn excellent scores (54,536), whereas delayed orders heavily drag down satisfaction with 5,401 low-score reviews (Note: Excellent = 5 stars, Average = 3–4 stars, Low = 1–2 stars).

**Questions:**
Q2) How does the combination of freight cost and delivery performance affect customer satisfaction?

**Output:**
| score_status | freight_value_status | Early | On time | Delay |
| :--- | :--- | :--- | :--- | :--- |
| Average_score | High freight_value | 41 | 0 | 26 |
| Average_score | Low freight_value | 24509 | 473 | 1544 |
| Average_score | Medium freight_value | 205 | 3 | 25 |
| Excellent_score | High freight_value | 51 | 0 | 30 |
| Excellent_score | Low freight_value | 54060 | 636 | 1189 |
| Excellent_score | Medium freight_value | 425 | 7 | 17 |
| Low_score | High freight_value | 45 | 0 | 96 |
| Low_score | Low freight_value | 7793 | 153 | 5228 |
| Low_score | Medium freight_value | 165 | 3 | 77 |

**Key insights:**
Low freight value drives the highest order volume and excellent reviews when delivered early (54,060), while high freight paired with delays results in mostly low scores (96).

--Q3)-How does customer satisfaction vary across geographic regions, and how do delivery performance and freight cost contribute to these regional differences?

| customer_region | score_status | freight_value_status | On time | Early | Delay | Total_reviews |
| :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| Southeast | Average_score | High freight_value | 0 | 12 | 0 | 12 |
| Southeast | Average_score | Low freight_value | 309 | 16590 | 953 | 17852 |
| Southeast | Average_score | Medium freight_value | 1 | 92 | 9 | 102 |
| Southeast | Average_score | Unknown freight_value | 0 | 0 | 19 | 19 |
| Southeast | Excellent_score | High freight_value | 0 | 10 | 2 | 12 |
| Southeast | Excellent_score | Low freight_value | 447 | 37919 | 771 | 39137 |
| Southeast | Excellent_score | Medium freight_value | 3 | 195 | 6 | 204 |
| Southeast | Excellent_score | Unknown freight_value | 0 | 0 | 20 | 20 |
| Southeast | Low_score | High freight_value | 0 | 23 | 4 | 27 |
| Southeast | Low_score | Low freight_value | 113 | 5397 | 3291 | 8801 |
| Southeast | Low_score | Medium freight_value | 0 | 70 | 33 | 103 |
| Southeast | Low_score | Unknown freight_value | 0 | 0 | 61 | 61 |
| South | Average_score | High freight_value | 0 | 9 | 0 | 9 |
| South | Average_score | Low freight_value | 63 | 3595 | 203 | 3861 |
| South | Average_score | Medium freight_value | 0 | 24 | 3 | 27 |
| South | Average_score | Unknown freight_value | 0 | 0 | 4 | 4 |
| South | Excellent_score | High freight_value | 0 | 10 | 0 | 10 |
| South | Excellent_score | Low freight_value | 81 | 7832 | 154 | 8067 |
| South | Excellent_score | Medium freight_value | 0 | 70 | 2 | 72 |
| South | Excellent_score | Unknown freight_value | 0 | 0 | 4 | 4 |
| South | Low_score | High freight_value | 0 | 3 | 2 | 5 |
| South | Low_score | Low freight_value | 12 | 1074 | 618 | 1704 |
| South | Low_score | Medium freight_value | 1 | 34 | 9 | 44 |
| South | Low_score | Unknown freight_value | 0 | 0 | 13 | 13 |
| Northeast | Average_score | High freight_value | 0 | 12 | 1 | 13 |
| Northeast | Average_score | Low freight_value | 61 | 2352 | 253 | 2666 |
| Northeast | Average_score | Medium freight_value | 1 | 56 | 9 | 66 |
| Northeast | Average_score | Unknown freight_value | 0 | 0 | 1 | 1 |
| Northeast | Excellent_score | High freight_value | 0 | 23 | 1 | 24 |
| Northeast | Excellent_score | Low freight_value | 56 | 4361 | 184 | 4601 |
| Northeast | Excellent_score | Medium freight_value | 4 | 94 | 8 | 106 |
| Northeast | Low_score | High freight_value | 0 | 9 | 3 | 12 |
| Northeast | Low_score | Low freight_value | 17 | 697 | 897 | 1611 |
| Northeast | Low_score | Medium freight_value | 2 | 38 | 22 | 62 |
| Northeast | Low_score | Unknown freight_value | 0 | 0 | 4 | 4 |
| North | Average_score | High freight_value | 0 | 1 | 0 | 1 |
| North | Average_score | Low freight_value | 7 | 485 | 33 | 525 |
| North | Average_score | Medium freight_value | 0 | 16 | 2 | 18 |
| North | Average_score | Unknown freight_value | 0 | 0 | 1 | 1 |
| North | Excellent_score | High freight_value | 0 | 4 | 1 | 5 |
| North | Excellent_score | Low freight_value | 13 | 885 | 18 | 916 |
| North | Excellent_score | Medium freight_value | 0 | 33 | 1 | 34 |
| North | Excellent_score | Unknown freight_value | 0 | 0 | 1 | 1 |
| North | Low_score | High freight_value | 0 | 5 | 0 | 5 |
| North | Low_score | Low freight_value | 2 | 150 | 126 | 278 |
| North | Low_score | Medium freight_value | 0 | 11 | 6 | 17 |
| North | Low_score | Unknown freight_value | 0 | 0 | 3 | 3 |
| Central-West | Average_score | High freight_value | 0 | 7 | 0 | 7 |
| Central-West | Average_score | Low freight_value | 33 | 1487 | 102 | 1622 |
| Central-West | Average_score | Medium freight_value | 1 | 17 | 2 | 20 |
| Central-West | Excellent_score | High freight_value | 0 | 4 | 0 | 4 |
| Central-West | Excellent_score | Low freight_value | 39 | 3063 | 62 | 3164 |
| Central-West | Excellent_score | Medium freight_value | 0 | 33 | 0 | 33 |
| Central-West | Excellent_score | Unknown freight_value | 0 | 0 | 1 | 1 |
| Central-West | Low_score | High freight_value | 0 | 5 | 2 | 7 |
| Central-West | Low_score | Low freight_value | 9 | 475 | 296 | 780 |
| Central-West | Low_score | Medium freight_value | 0 | 12 | 7 | 19 |
| Central-West | Low_score | Unknown freight_value | 0 | 0 | 4 | 4 |

  Note : freight_cost IS NULL THEN 'Unknown freight_value'
         if freight_cost <= 100 THEN 'Low freight_value'
          if freight_cost <= 200 THEN 'Medium freight_value'
          otherwise 'High freight_value'
          
  **Key insights:** Early deliveries with low freight drive 5-star reviews everywhere (37,919 in Southeast), while delays trigger 1–2 star backlash—hitting the Northeast hardest, where late orders cause more bad reviews (897) than early ones (697).

**Questions:**
Q4) How does customer satisfaction change when customers experience both above-average freight costs and delivery delays?

| Freight_Cost_Status | delivery_status | score_status | Total_Orders |
| :--- | :--- | :--- | :--- |
| Above Avg | Delay | Average_score | 502 |
| Above Avg | Delay | Excellent_score | 375 |
| Above Avg | Delay | Low_score | 1764 |
| Above Avg | On time/Early | Average_score | 7119 |
| Above Avg | On time/Early | Excellent_score | 14240 |
| Above Avg | On time/Early | Low_score | 3308 |
| Below Avg | Delay | Average_score | 1068 |
| Below Avg | Delay | Excellent_score | 835 |
| Below Avg | Delay | Low_score | 3552 |
| Below Avg | On time/Early | Average_score | 18112 |
| Below Avg | On time/Early | Excellent_score | 40939 |
| Below Avg | On time/Early | Low_score | 4851 |
| Normal avg | Delay | Average_score | 25 |
| Normal avg | Delay | Excellent_score | 26 |
| Normal avg | Delay | Low_score | 85 |

**Key insights:**
When above-average freight costs combine with delivery delays, most orders receive a low score (1,764 vs. 375 excellent), whereas delivering on time or early flips the outcome to overwhelmingly excellent reviews (14,240).

$$\text{Freight Cost Status} = \begin{cases} \text{Above Avg} & \text{if } \sum(\text{Freight Cost}) > \text{AVG}\left(\sum(\text{Freight Cost})\right) \\ \text{Below Avg} & \text{if } \sum(\text{Freight Cost}) < \text{AVG}\left(\sum(\text{Freight Cost})\right) \\ \text{Normal avg} & \text{otherwise} \end{cases}$$


**Questions:**
Q5) How does seller-to-customer distance relate to delivery delays and customer satisfaction?

**Output:**
| distance_tier | Early/On time | Late / Undelivered | Total_Reviews | avg_review_score |
| :--- | :--- | :--- | :--- | :--- |
| Local | 25495 | 1614 | 27109 | 4.24 |
| Regional | 39084 | 3667 | 42751 | 4.09 |
| Long distance | 15915 | 1529 | 17444 | 4.06 |
| Remote | 8075 | 1422 | 9497 | 3.93 |

**Key insights:**
As seller-to-customer distance increases from Local to Remote, the share of late or undelivered orders climbs steadily and average review scores drop from 4.24 down to 3.93.

*Note: Distance tiers are grouped by `max_distance_km` as Local (0–250 km), Regional (251–750 km), Long distance (751–1500 km), and Remote (>1500 km).*



**Questions:**
Q6)Which geographic regions experience the largest changes in customer satisfaction across years and quarters and are these changes associated with delivery delays or freight costs?

| customer_region | purchase_year | purchase_quarter | total_orders | avg_review_score | pq_avg_review_score | score_change_qoq | avg_order_freight | late_delivery_pct |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Central-West | 2017 | 1 | 263 | 4.03 | NULL | NULL | 25.92 | 2.41 |
| Central-West | 2017 | 2 | 532 | 4.07 | 4.03 | 0.04 | 24.64 | 2.94 |
| Central-West | 2017 | 3 | 704 | 4.20 | 4.07 | 0.13 | 26.15 | 2.47 |
| Central-West | 2017 | 4 | 1066 | 4.06 | 4.20 | -0.14 | 25.56 | 7.49 |
| Central-West | 2018 | 1 | 1300 | 3.85 | 4.06 | -0.21 | 25.14 | 13.49 |
| Central-West | 2018 | 2 | 1130 | 4.22 | 3.85 | 0.37 | 28.52 | 3.86 |
| Central-West | 2018 | 3 | 693 | 4.25 | 4.22 | 0.03 | 29.58 | 4.25 |
| North | 2017 | 1 | 148 | 4.05 | NULL | NULL | 39.31 | 5.63 |
| North | 2017 | 2 | 230 | 4.19 | 4.05 | 0.14 | 35.28 | 3.15 |
| North | 2017 | 3 | 251 | 4.18 | 4.19 | -0.01 | 38.22 | 3.25 |
| North | 2017 | 4 | 318 | 3.94 | 4.18 | -0.24 | 40.18 | 7.32 |
| North | 2018 | 1 | 375 | 3.49 | 3.94 | -0.45 | 41.39 | 19.17 |
| North | 2018 | 2 | 306 | 4.01 | 3.49 | 0.52 | 45.55 | 10.33 |
| North | 2018 | 3 | 199 | 4.37 | 4.01 | 0.36 | 48.86 | 3.05 |
| Northeast | 2016 | 4 | 34 | 4.28 | NULL | NULL | 39.31 | 0.00 |
| Northeast | 2017 | 1 | 487 | 3.96 | 4.28 | -0.32 | 32.41 | 9.44 |
| Northeast | 2017 | 2 | 944 | 3.97 | 3.96 | 0.01 | 32.73 | 6.68 |
| Northeast | 2017 | 3 | 1341 | 4.03 | 3.97 | 0.06 | 33.60 | 9.48 |
| Northeast | 2017 | 4 | 1707 | 3.83 | 4.03 | -0.20 | 34.58 | 14.48 |
| Northeast | 2018 | 1 | 1945 | 3.64 | 3.83 | -0.19 | 36.39 | 21.17 |
| Northeast | 2018 | 2 | 1724 | 3.95 | 3.64 | 0.31 | 37.90 | 13.48 |
| Northeast | 2018 | 3 | 1093 | 4.21 | 3.95 | 0.26 | 40.99 | 4.50 |
| South | 2016 | 4 | 54 | 3.61 | NULL | NULL | 24.91 | 0.00 |
| South | 2017 | 1 | 802 | 4.12 | 3.61 | 0.51 | 22.37 | 4.41 |
| South | 2017 | 2 | 1434 | 4.23 | 4.12 | 0.11 | 22.73 | 2.30 |
| South | 2017 | 3 | 1881 | 4.29 | 4.23 | 0.06 | 22.62 | 3.03 |
| South | 2017 | 4 | 2439 | 4.03 | 4.29 | -0.26 | 23.16 | 7.68 |
| South | 2018 | 1 | 3056 | 3.93 | 4.03 | -0.10 | 23.25 | 12.49 |
| South | 2018 | 2 | 2631 | 4.30 | 3.93 | 0.37 | 27.28 | 2.72 |
| South | 2018 | 3 | 1631 | 4.35 | 4.30 | 0.05 | 28.60 | 2.19 |
| Southeast | 2016 | 4 | 202 | 3.51 | NULL | NULL | 19.78 | 0.58 |
| Southeast | 2017 | 1 | 3449 | 4.13 | 3.51 | 0.62 | 19.37 | 2.31 |
| Southeast | 2017 | 2 | 6112 | 4.15 | 4.13 | 0.02 | 19.15 | 3.74 |
| Southeast | 2017 | 3 | 8282 | 4.25 | 4.15 | 0.10 | 19.34 | 2.37 |
| Southeast | 2017 | 4 | 12043 | 4.07 | 4.25 | -0.18 | 19.65 | 7.58 |
| Southeast | 2018 | 1 | 14347 | 3.93 | 4.07 | -0.14 | 19.54 | 11.35 |
| Southeast | 2018 | 2 | 13850 | 4.24 | 3.93 | 0.31 | 20.47 | 3.08 |
| Southeast | 2018 | 3 | 8763 | 4.28 | 4.24 | 0.04 | 20.92 | 4.21 |

**Key insights:**  Ratings crashed across all regions in Q1 2018 when late deliveries spiked—hitting the North (3.49 score at 19.17% late) and Northeast (3.64 score at 21.17% late) hardest—before rebounding sharply in Q2–Q3 once delays dropped, even as shipping fees increased.

