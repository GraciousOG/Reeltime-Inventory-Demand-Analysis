# ReelTime: Catalogue Demand & Stock-Purchasing Analysis

**Tools:** SQL (PostgreSQL / PgAdmin 4 Relational Database), Executive Presentation  
**Dataset:** 15 relational tables (`film`, `inventory`, `rental`, `payment`, `customer`, `actor`, `address`, etc.) covering 1,000 film titles across 2 store locations.

---

## 📌 Project Overview
**ReelTime** operates two physical rental stores across a **1,000-title film catalogue**, with operational data stored across 15 separate relational tables. Commercial & Store Operations requested an evidence-based review of demand concentration, store-level inventory differences, shelf gaps, and customer value ahead of the annual stock-purchasing meeting.

**Business Goal:** Protect margins in a shrinking physical rental market by identifying high-demand titles to renew, unstocked/weak titles to retire, assortment imbalances between stores, and a core monthly metric for managers to track.

---

## 🔍 Analysis Approach & Data Validation
* **Schema & Integrity Validation:** Validated 15 relational tables for nulls, duplicates, primary/foreign keys, and cross-table consistency.
* **Multi-Table SQL Joins & Set Operations:** Joined `film`, `inventory`, `rental`, and `payment` tables to attribute rental activity and revenue to the physical store holding each copy, using subqueries and `INTERSECT` to compare store-level inventory coverage.
* **Revenue Qualification:** Treated `payment` totals as a revenue proxy rather than net profit, noting the absence of an operating-cost ledger before making margin claims.

---

## 📊 Key Findings

### 1. Catalogue Coverage & Shelf Gaps
* **95.8% Catalogue Utilization:** **958 of 1,000 titles** have recorded rental activity.
* **4.2% Unstocked Gap:** **42 titles** have never been rented and are not currently stocked in either store.
* **Store Assortment Imbalance:** **563 titles** are stocked in both stores simultaneously, while **196 titles** are stocked in Store 1 but missing from Store 2.

### 2. Demand by Rating & Top Titles
* **PG-13 Leads Demand:** **PG-13** is the highest-performing rating segment with **3,585 rentals**, followed by **NC-17** (~3.29k), **PG** (~3.21k), **R** (~3.18k), and **G** (~2.77k).
* **Broad PG Engagement:** Out of 194 **PG** titles, 183 have active rentals (**~94.3%** segment utilization).
* **Top Performers:** *Bucket Brotherhood* is the most-rented title overall (**34 rentals**), while *Love Suicides* leads Store 1 activity (**20 rentals**).

### 3. Store Revenue & Customer Concentration
* **Balanced Store Revenue:** Store 1 generated **$30,252.12** and Store 2 generated **$31,059.92**-a narrow **$807.80** difference despite distinct shelf assortments.
* **Customer & Actor Signals:** All **599 customers** have rented at least one film, led by top customer **Eleanor Hunt ($211.55)**. No customers share a street address in the database, ruling out household-based promotions. Meanwhile, **181 of 200 actors** appear in more than 20 films (led by Susan Davis with 54 and Gina Degeneres with 42), offering strong cross-sell hooks.

---

## 🎯 Operating Metric & Recommendations

### Primary Metric to Monitor: **Catalogue Utilization Rate**
> $$\text{Catalogue Utilization Rate} = \frac{\text{Unique Titles Rented by a Store}}{\text{Unique Titles Stocked by That Store}} \text{ (Tracked Monthly)}$$
* **Baseline:** **95.8%** overall catalogue utilization.
* **Guardrail:** Track Store 1 and Store 2 separately alongside stock-outs and payment revenue, and refrain from labelling payment totals as "profit" until operating cost fields are captured.

### Action Plan Before Annual Stock Purchasing
1. **Build a Monthly Store Scorecard:** Track Catalogue Utilisation Rate, rentals per stocked title, stock-outs, unique titles, and payment revenue by store.
2. **Audit the 42 Unstocked Titles:** Test demand signals before purchasing, acquire selectively or retire dead titles from the active catalogue.
3. **Rebalance Store Assortments:** Review the 196 Store 1-only titles and local demand patterns rather than forcing identical shelves across both locations.
4. **Protect High-Demand Availability:** Prioritise stock availability for top-renting titles and PG-13 films, while leveraging popular actors for cross-sell recommendations.
5. **Capture Operating Costs:** Add cost fields and a consistent store-attribution rule to measure true net contribution.

---

## 📁 Repository Structure
* `sql/reeltime_rental_analysis.sql` - SQL queries covering customer payments, inventory availability, set operations (`INTERSECT`), actor film counts, rating breakdowns, and store revenue.
* `presentation/ReelTime_Stock_Decisions.pdf` - 9-slide executive deck summarising catalogue demand, store coverage, and stock-purchasing recommendations.
