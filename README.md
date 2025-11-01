# 📦 Circle Parcel KPI Analysis (BigQuery Project)

This project analyzes parcel logistics performance using **Google BigQuery**, focusing on key delivery KPIs such as shipping time, delivery time, and delay rate.  
It demonstrates SQL data cleaning, transformation, and aggregation skills for real-world e-commerce data.

---

## 🚀 Objectives

- Format and clean raw date fields (`date_purchase`, `date_shipping`, `date_delivery`, `date_cancelled`) using `PARSE_DATE()`
- Add calculated time metrics (`shipping_time`, `delivery_time`, `total_time`) with `DATE_DIFF()`
- Generate KPI summaries for:
  - Global metrics
  - Transporter-level comparisons
  - Priority-level comparisons
  - Monthly time trends
- Calculate **delay rate** for late deliveries (over 5 days)

---

## 🧩 Dataset

Simulated datasets stored in BigQuery under:
- `course15.circle_parcel`
- `course15.circle_parcel_product`

---

## ⚙️ Key SQL Concepts Used

- **Data cleaning:** `PARSE_DATE()`, `FORMAT_STRING()`
- **Time calculations:** `DATE_DIFF()`, `SAFE_DIVIDE()`
- **Aggregations:** `COUNT()`, `AVG()`, `ROUND()`, `GROUP BY`
- **Time extraction:** `EXTRACT(MONTH FROM date_purchase)`
- **Conditional logic:** `CASE WHEN` for parcel status classification

---

## 📊 Example Metrics

| Metric | Description |
|--------|--------------|
| `shipping_time` | Days between purchase and shipment |
| `delivery_time` | Days between shipment and delivery |
| `total_time` | Days between purchase and delivery |
| `delay_rate` | % of parcels delivered in more than 5 days |

---

## 🧮 Sample Query (Delay Calculation)

```sql
SELECT
  *,
  CASE
    WHEN date_delivery IS NULL THEN NULL
    WHEN DATE_DIFF(date_delivery, date_purchase, DAY) > 5 THEN 1
    ELSE 0
  END AS delay
FROM `course15.circle_parcel_kpi`;
```

---

## 📈 Results

- Built intermediate tables:
  - `cc_parcel_kpi`
  - `cc_parcel_kpi_global`
  - `cc_parcel_kpi_transporter`
  - `cc_parcel_kpi_priority`
  - `cc_parcel_kpi_month`
- Created meaningful insights on shipping efficiency, delay rates, and priority-level patterns.

---

## 💡 Skills Demonstrated

- Data transformation in BigQuery  
- SQL query optimization using CTEs  
- Analytical reasoning for KPI calculation  
- Reporting-ready output design  

---

## 🧑‍💻 Author

**İlker Keleş**  
[LinkedIn](https://www.linkedin.com/in/ilkerkeles) • [GitHub](https://github.com/yourusername)

---

