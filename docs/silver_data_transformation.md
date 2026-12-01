# Silver Layer Data Cleaning & Transformation Documentation

The Silver layer contains cleaned, standardized, and validated data transformed from the Bronze layer. The main objective is to improve data quality, maintain consistency, handle missing values, and prepare the data for Gold-layer analytics.

## 1. Customers (`silver.olist_customers`)

- Removed quotation marks and trimmed whitespace from customer IDs.
- Standardized customer city names and state abbreviations.
- Validated `customer_id` as NOT NULL and unique.
- Allowed duplicate `customer_unique_id` values because one unique customer can have multiple customer IDs.
- **Grain:** One row per `customer_id`.

## 2. Geolocation (`silver.olist_geolocation`)

- Converted ZIP prefixes and latitude/longitude into appropriate numeric data types.
- Standardized city names by removing accents and converting to lowercase.
- Standardized Brazilian state abbreviations into full state names.
- Removed invalid geographic coordinates.
- Aggregated latitude and longitude using `AVG()` for each ZIP prefix.
- Validated ZIP prefix uniqueness, missing coordinates and Bronze-to-Silver coordinate reconciliation.
- **Grain:** One row per ZIP prefix.
- **Final records:** 19,010.

## 3. Sellers (`silver.olist_sellers`)

- Removed quotation marks and trimmed seller IDs and ZIP prefixes.
- Standardized seller city names using the geolocation table.
- Used the original seller city as a fallback when geolocation data was unavailable.
- Converted Brazilian state abbreviations into full state names.
- Validated seller ID uniqueness and ZIP-prefix relationships.
- **Grain:** One row per `seller_id`.

## 4. Products (`silver.olist_products`)

- Cleaned product IDs and converted numeric attributes into appropriate data types.
- Translated Portuguese product categories into English using the category translation table.
- Used the original category as a fallback when English translation was unavailable.
- Handled missing numeric attributes without automatically replacing NULL values with zero.
- Validated product ID uniqueness and category translation table uniqueness.
- **Grain:** One row per `product_id`.

### 5. Orders (`silver.olist_orders`)

* Cleaned order IDs and customer IDs by trimming whitespace, stripping double quotes, and converting empty strings to `NULL`.
* Standardized `order_status` into lowercase.
* Converted order timestamps into `DATETIME2(0)` and estimated delivery dates into `DATE` using `TRY_CAST`.
* Applied mandatory field validation:
  * `order_id` must not be `NULL` or empty.
* Applied date-level chronological validation (when both timestamps exist):
  * Purchase must not occur after approval, carrier handoff, or customer delivery.
  * Approval must not occur after carrier handoff or customer delivery.
  * Carrier handoff must not occur after customer delivery.
  * Estimated delivery date must not be earlier than the carrier handoff date.
* Preserved `NULL` timestamps for incomplete or in-transit orders.
* **Grain:** One row per `order_id`.

## 6. Order Items (`silver.olist_order_items`)

- Cleaned order, product and seller IDs.
- Converted item IDs into integers and monetary values into decimal data types.
- Validated relationships with Silver Orders, Products and Sellers.
- Applied data-quality rules:
  - Mandatory order, item, product and seller IDs.
  - Price must be greater than zero.
  - Freight value must be zero or greater.
  - Shipping limit date must not be NULL.
  - Shipping limit date must not precede purchase timestamp.
- Separated invalid records into `silver.olist_order_items_rejected`.
- Preserved rejection reasons for future investigation.
- **Grain:** One row per `(order_id, order_item_id)`.

  ## 7 Order Payments (`silver.olist_order_payments`)

* Cleaned `order_id` by stripping double quotes and filtered out `NULL` order records.
* Standardized `payment_type` to lowercase and mapped values (`boleto` $\rightarrow$ `bank_slip`, `not_defined` $\rightarrow$ `unknown`).
* Cast `payment_sequential` and `payment_installments` to `INT`, and `payment_value` to `DECIMAL(10,2)`.
* **Grain:** One row per payment transaction (`order_id` + `payment_sequential`).

  ### 8. Order Reviews (`silver.olist_order_reviews`)

* Cleaned `review_id` and `order_id` by stripping double quotes, and replaced missing comment titles and messages with `'Not submitd'` and `'Not commented'`.
* Cast `review_score` to `INT`, `review_creation_date` to `DATE`, and `review_answer_timestamp` to `DATETIME2(0)`.
* Filtered for non-null `review_id`, valid scores (`1`–`5`), non-null dates, and ensured `review_creation_date <= review_answer_timestamp`.
* Deduplicated records per `review_id` using `ROW_NUMBER()` ordered by latest `review_creation_date`.
* **Grain:** One row per unique `review_id`.

## Summary

The Silver layer transformations focus on:

- Removing unnecessary quotes and whitespace.
- Standardizing text, city names, state names, and payment categories.
- Converting columns to appropriate data types.
- Handling missing values in review comments and product attributes.
- Removing duplicates and invalid records.
- Validating timestamps and chronological sequences.
- Preparing consistent data for the Gold-layer dimensions, facts, and business analysis.

**Data quality consideration:** All filtering rules and placeholder values should be documented because they can influence downstream analysis, especially customer satisfaction, delivery performance, and product-level metrics.
