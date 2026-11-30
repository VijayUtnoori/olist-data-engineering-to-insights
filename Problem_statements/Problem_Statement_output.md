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




**Questions:**
Q4) How does customer satisfaction change when customers experience both above-average freight costs and delivery delays?

**Output:**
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

