# Northwind Sales Analytics — SQL Questions 1–10

## Project overview

This project analyzes the Northwind sample database using PostgreSQL. It answers ten business questions using joins, aggregations, CTEs, and window functions.

- **Database:** PostgreSQL
- **Dataset:** Northwind
- **Revenue definition:** `unit_price * quantity * (1 - discount)`
- **Date range in this dump:** July 1996 to May 1998
- **Tables used:** `customers`, `orders`, `order_details`, `products`, and `categories`

## Repository structure

```text
sales_analytics/
├── 01_top_customers.sql
├── 02_monthly_revenue.sql
├── 03_best_selling_categories.sql
├── 04_shipping_delay.sql
├── 05_orders_by_region.sql
├── 06_year_over_year_growth.sql
├── 07_repeat_purchase_rate.sql
├── 08_monthly_cohort_retention.sql
├── 09_customer_revenue_ranking.sql
├── 10_data_quality_check.sql
└── README.md
```

## Questions, answers, and business decisions

### Q1. Who are the top 10 customers by revenue?

**Answer:** The top three are QUICK-Stop (110,277.31), Ernst Handel (104,874.98), and Save-a-lot Markets (104,361.95). Revenue is discount-adjusted and customers are ranked by total revenue.

**Decision supported:** Prioritize high-value customer relationships and identify accounts that contribute most to sales.

### Q2. How much revenue was generated each month?

**Answer:** Monthly revenue is returned for every month in the dataset. The highest month is April 1998, with 123,798.68.

**Decision supported:** Understand seasonality and support monthly sales planning and performance monitoring.

### Q3. Which product categories sell the most?

**Answer:** Beverages lead by units sold (9,532), followed by Dairy Products (9,149) and Confections (7,906).

**Decision supported:** Inform category-level inventory, merchandising, and replenishment priorities.

### Q4. What is the average shipping-date variance against the required date?

**Answer:** The average is **-19.35 days** across 809 orders with both dates. The negative value means the recorded ship date was, on average, 19.35 days before the required date.

**Decision supported:** Monitor fulfillment timing against promised dates. This is a shipping-date comparison, not actual doorstep delivery time, because Northwind does not contain a customer-delivered timestamp.

### Q5. How many orders come from each customer state or region?

**Answer:** The largest group is **Not specified** (520 orders), followed by SP (49), RJ (34), and ID (31).

**Decision supported:** Identify geographic sales concentrations and improve region data completeness. The `region` field contains international state/province values, not only US states.

### Q6. What is the year-over-year revenue growth?

**Answer:** Discount-adjusted annual revenue is:

| Year | Revenue | Previous-year revenue | YoY growth |
|---:|---:|---:|---:|
| 1996 | 208,083.97 | — | — |
| 1997 | 617,085.20 | 208,083.97 | 196.56% |
| 1998 | 440,623.87 | 617,085.20 | -28.60% |

The 1996 and 1998 figures are partial years (the data starts in July 1996 and ends in May 1998). Therefore, the percentages are mathematical comparisons of the available calendar-year totals, not like-for-like full-year growth rates. In particular, 1998 is incomplete.

**Decision supported:** Track revenue direction year over year, while avoiding misleading conclusions from incomplete periods. A fair comparison should use matching months across years.

### Q7. What percentage of purchasing customers made repeat purchases?

**Answer:** **98.88%** (88 of 89 purchasing customers) placed at least two distinct orders. A repeat customer is defined as a customer with two or more orders in the dataset.

**Decision supported:** Gauge repeat-customer activity and help decide whether retention programs or customer reactivation campaigns need further investigation. The rate is based only on the observed dataset period.

### Q8. What does monthly customer cohort retention look like?

**Answer:** A cohort is grouped by the month of its first order. A customer is considered active in a later month if they placed at least one order in that month. The SQL returns a long-form retention table with cohort month, month number since first order, cohort size, active customers, and retention percentage.

The first six months of the cohort table are summarized below. `M0` is the acquisition month; later columns are months since first order. A dash means that month is outside the available observation period for that cohort.

| Cohort | Size | M0 | M1 | M2 | M3 | M4 | M5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1996-07 | 20 | 100.0% | 20.0% | 20.0% | 20.0% | 20.0% | 30.0% |
| 1996-08 | 14 | 100.0% | 42.9% | 28.6% | 21.4% | 21.4% | 28.6% |
| 1996-09 | 9 | 100.0% | 33.3% | 11.1% | 11.1% | 11.1% | 11.1% |
| 1996-10 | 9 | 100.0% | 33.3% | 33.3% | 22.2% | 44.4% | 55.6% |
| 1996-11 | 10 | 100.0% | 70.0% | 50.0% | 20.0% | 30.0% | 30.0% |
| 1996-12 | 5 | 100.0% | 60.0% | 0.0% | 20.0% | 40.0% | 0.0% |
| 1997-01 | 5 | 100.0% | 0.0% | 40.0% | 0.0% | 20.0% | 0.0% |
| 1997-02 | 2 | 100.0% | 50.0% | 0.0% | 0.0% | 0.0% | 0.0% |
| 1997-03 | 1 | 100.0% | 0.0% | 100.0% | — | — | — |
| 1997-04 | 4 | 100.0% | 0.0% | 25.0% | 25.0% | 25.0% | 0.0% |
| 1997-05 | 2 | 100.0% | 0.0% | 50.0% | 50.0% | 50.0% | 0.0% |
| 1997-06 | 2 | 100.0% | 0.0% | 0.0% | 0.0% | 50.0% | 50.0% |
| 1997-07 | 1 | 100.0% | 0.0% | 100.0% | 100.0% | 0.0% | 0.0% |
| 1997-08 | 2 | 100.0% | 0.0% | 50.0% | 0.0% | 50.0% | 50.0% |
| 1997-09 | 1 | 100.0% | 0.0% | 0.0% | 0.0% | 100.0% | 0.0% |
| 1997-11 | 1 | 100.0% | 0.0% | 0.0% | 100.0% | 100.0% | 100.0% |
| 1998-01 | 1 | 100.0% | 0.0% | 100.0% | — | — | — |

The small cohort sizes mean percentages can change sharply when one customer returns or does not return. Recent cohorts also have fewer observable months.

**Decision supported:** Compare customer retention across acquisition months and identify cohorts that may benefit from onboarding, follow-up, or retention campaigns.

### Q9. How do customers rank by revenue using a window function?

**Answer:** The `RANK()` window function places QUICK-Stop first (110,277.31), Ernst Handel second (104,874.98), and Save-a-lot Markets third (104,361.95). The query returns the top 10 ranked customers.

**Decision supported:** Create a repeatable customer revenue leaderboard for account prioritization and sales reviews.

### Q10. Are there basic data-quality issues in the order data?

**Answer:** The checks in `10_data_quality_check.sql` return **0 issues** for each of the following in this dataset:
- Duplicate `(order_id, product_id)` order-detail keys
- Negative unit prices, non-positive quantities, or discounts outside 0–1
- Order-detail rows without a matching order
- Orders without a matching customer

**Decision supported:** Establish a basic data-quality baseline before trusting sales metrics. These checks do not prove that every field is complete or semantically correct; they cover the listed conditions only.

## How to run

1. Restore the provided Northwind PostgreSQL dump into a database.
2. Open the database in pgAdmin, DBeaver, or `psql`.
3. Run the SQL files in order, `01` through `10`. Each file is a separate question and can also be run independently.
4. Review the result grid for each query. Q8 returns one row per cohort and month number, so it can be exported or pivoted for a spreadsheet-style cohort matrix.

## Notes and assumptions

- Revenue uses the order-line discount: `unit_price * quantity * (1 - discount)`.
- Monthly and annual revenue are grouped by `orders.order_date`.
- The YoY query uses calendar-year totals. Partial years are explicitly flagged above.
- Repeat purchase means at least two distinct orders in the available dataset period.
- Cohort month is the first order month observed for each customer in this dataset; it may not be the customer's true first-ever purchase outside the dataset.
- Cohort activity is monthly and counts a customer once per month, even if they placed multiple orders that month.
- Shipping variance is `shipped_date - required_date`, not actual delivery delay.
- The data-quality query is a targeted set of checks, not a complete audit.
