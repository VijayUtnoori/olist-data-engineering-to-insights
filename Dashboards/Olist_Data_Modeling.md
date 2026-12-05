## Data Model Architecture

* **Schema Type:** Galaxy Schema (Fact Constellation) — **4 Fact Tables** + **4 Dimension Tables**
* **Relationship Pattern:** Single-directional `1:*` (One-to-Many) using surrogate keys (`_key`)

> **Why `gold fact_orders` connects to other Fact tables:**  
> Because `fact_orders` has a strict **1-row-per-order** grain (`order_id` is unique), it acts structurally like a dimension on the **`1`** side of `1:*` relationships. However, since it stores transactional timestamps and numeric delivery metrics (`approval_delay_hours`, `delivery_variance_days`), it is modeled as a **Fact table**.

---

### Fact Tables (What is Measured)

| Table Name | Grain (1 Row Represents...) | Primary Key |
| :--- | :--- | :--- |
| **`gold fact_orders`** | One unique customer order (Header level) | `order_key` |
| **`gold fact_order_items`** | One individual product line item within an order | `order_item_key` |
| **`gold fact_payments`** | One payment installment or payment method used per order | `payment_key` |
| **`gold fact_reviews`** | One customer review submitted for an order | `review_key` |

---

### Dimension Tables (How Data is Sliced)

| Table Name | Grain (1 Row Represents...) | Primary Key | Filter Path |
| :--- | :--- | :--- | :--- |
| **`gold dim_date`** | One calendar day | `date_key` | Filters `fact_orders` $\rightarrow$ cascades to all child facts |
| **`gold dim_customers`** | One customer order profile (`customer_id`) | `customer_key` | Filters `fact_orders` $\rightarrow$ cascades to all child facts |
| **`gold dim_products`** | One unique product SKU | `product_key` | Filters `fact_order_items` directly |
| **`gold dim_sellers`** | One unique merchant / seller | `seller_key` | Filters `fact_order_items` directly |


<img width="886" height="791" alt="image" src="https://github.com/user-attachments/assets/61cb69cc-d0d7-488f-a881-7443e3e419e7" />
