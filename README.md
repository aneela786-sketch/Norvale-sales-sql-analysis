# Norvale Car Sales Performance Analysis (SQL)

Norvale sold 1,530 cars for £45.16M in 2024–2025. The North earned the most, March and September were the peaks, and mid-range cars brought in nearly half the revenue.

## Goal
Use SQL to find out how Norvale is performing and where it could do better.

## Data
The `Sales` table has one row per car sold. It covers 1 January 2024 to 28 December 2025, with 4 regions and 8 models. There were no missing prices or stray spaces in Region. All work used a copy, `Norvale_Project`, so the original was not changed.

## Tools
SQLite, DB Browser for SQLite.

**SQL skills used:**
- **Aggregate functions:** `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- **String function:** `TRIM`
- **Date function:** `strftime`
- **Numeric function:** `ROUND`
- **Other:** `CASE`, `GROUP BY`, `ORDER BY`, `LIMIT`, `DISTINCT`

## Findings

### 1. Overall performance
Norvale sold **1,530 cars** for **£45.16M**, at an average of **£29,517** and a **5.2%** average discount.
**So what:** this is the baseline for measuring future sales and discounts.

![Overall results](images/q1_overall.svg)

### 2. Revenue by region
The North earned the most (**£12.39M**). The Midlands came second but gave the biggest average discount (**6.8%**).
**So what:** Midlands discounts are worth reviewing.

![Revenue by region](images/q2_region.svg)

### 3. Monthly sales
March and September were the peaks, bringing in **31%** of revenue. Revenue grew **5.4%** from 2024 to 2025.
**So what:** stock and staff should be ready for these months. UK number plate changes are a likely reason.

![Monthly revenue table](images/q3_monthly_table.svg)

![Monthly revenue chart](images/q3_monthly_chart.svg)

### 4. Top 5 models
Terra earned the most (**£8.43M**). Summit came close (**£8.10M**) with 90 fewer cars.
**So what:** each extra Summit sale adds a lot of revenue.

![Top 5 models](images/q4_models.svg)

### 5. Price groups
Mid-range cars made **£21.88M (48%)**. Premium earned as much as Budget with about half as many cars.
**So what:** mid-range is the core business, and premium sales are valuable.

![Price groups](images/q5_price_groups.svg)

### 6. Day of the week
Tuesday earned the most (**£6.79M**), Wednesday sold the most cars (**233**) and Saturday was lowest on both.
**So what:** Saturday may have room to improve.

![Sales by day](images/q6_weekday.svg)

## Recommendations
1. **Plan for the peaks:** have stock, staff and finance offers ready before March and September.
2. **Review Midlands discounts:** test whether smaller discounts still win the same sales.
3. **Test a Saturday or August offer:** check whether it adds sales without cutting revenue per car.

## Next step
Some customers appear to buy several cars on one day at higher discounts. Analysing these possible fleet buyers separately could change the regional picture.

## SQL
See [norvale_analysis.sql](norvale_analysis.sql).
