# cosupply_chain
End-to-end supply chain and shipping operations analysis using SQL Server and Power BI: SLA breach tracking, shipping variance metrics, discount segmentation, profit at risk, and regional/monthly order trends.
## Project Overview
This project delivers an end-to-end supply chain and shipping performance analysis using **SQL Server (T-SQL)** for data cleaning, segmentation, and variance calculations, alongside an interactive two-page **Power BI** dashboard for executive decision-making.

---

## Key Business Insights
* **High Operational Delay Pressure:** Out of **66K** total orders, **36K** experienced shipping delays, resulting in a **57.31% SLA Breach Rate**—indicating systemic bottlenecks in delivery fulfillment.
* **Discounts Do Not Drive Delays:** SLA breach rates remain nearly constant (~57%) across all discount tiers (`1Low`, `2Medium`, `3High`), proving that delays are driven by logistics operations rather than promotional pricing.
* **Financial Exposure (`Profit at Risk`):** Orders in lower discount tiers (`1Low` and `2Medium`) carry the highest profit at risk (`$1.02M` and `$0.91M` respectively) due to higher profit margins and volume, making them the top priority for SLA protection.
* **Shipping Mode Performance & Volatility:** Shipping methods exhibit distinct delay profiles—for example, `First Class` shows a 100% breach rate on delayed segments, while `Standard Class` carries the largest cumulative financial exposure (`$0.87M` at risk) due to order volume.
* **Cancellation Concentration in `TRANSFER` Payments:** All recorded order cancellations occur under the `TRANSFER` payment type (`7.56%` cancellation rate), highlighting a specific payment/order-processing friction point that requires operational review.
* **Geographic & Temporal Demand Patterns:** Combining monthly order trends with regional mapping identifies peak demand periods and high-pressure regions to guide capacity planning and carrier allocation.

---

## Tools & Technical Workflow
* **SQL Server (T-SQL):** Data type standardization (`TRY_CAST`, `REPLACE`), logical discount tier segmentation (`CASE`), shipping variance metrics (`MIN`, `MAX`, `AVG`, `STDEV`), and time dimension extraction (`YEAR`, `MONTH`).
* **Power BI:** Custom DAX measures (`Total_Orders`, `ON_Time_Orders`, `Delayed_Orders`, `SLA Breach Rate%`, `Profit_AT_Risk`, `Cancellation Rate%`), cross-page navigation, and synced slicers across two analytical views:
  1. **Page 1:** *Shipping Performance & Financial Risk*
  2. **Page 2:** *Geographic & Monthly Order Trends*
