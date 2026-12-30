-- NORVALE CAR SALES ANALYSIS (SQLite)

-- Make a fresh working copy so the original Sales table is never changed.
DROP TABLE IF EXISTS Norvale_Project;
CREATE TABLE Norvale_Project AS SELECT * FROM Sales;

-- Check the data: rows, dates, regions, models, missing prices and stray spaces.
-- Result: 1,530 rows, no missing prices and no stray spaces, so no TRIM update was needed.
SELECT
  COUNT(*) AS total_rows,
  MIN(Purchase_Date) AS first_sale,
  MAX(Purchase_Date) AS last_sale,
  COUNT(DISTINCT TRIM(Region)) AS regions,
  COUNT(DISTINCT TRIM(Model_Name)) AS models,
  SUM(Purchase_Price IS NULL) AS missing_prices,
  SUM(Region <> TRIM(Region)) AS regions_with_spaces
FROM Norvale_Project;

-- 1. How did Norvale do overall?
SELECT
  COUNT(*) AS cars_sold,
  SUM(Purchase_Price) AS total_revenue,
  ROUND(AVG(Purchase_Price)) AS avg_sale_price,
  ROUND(AVG(Discount_Pct) * 100, 1) AS avg_discount_pct
FROM Norvale_Project;

-- 2. Which region makes the most money?
SELECT
  Region,
  COUNT(*) AS cars_sold,
  SUM(Purchase_Price) AS revenue,
  ROUND(AVG(Discount_Pct) * 100, 1) AS avg_discount_pct
FROM Norvale_Project
GROUP BY Region
ORDER BY revenue DESC;

-- 3. How do sales change month by month?
SELECT
  strftime('%Y-%m', Purchase_Date) AS month,
  COUNT(*) AS cars_sold,
  SUM(Purchase_Price) AS revenue
FROM Norvale_Project
GROUP BY month
ORDER BY month;

-- 4. What are the top 5 car models by revenue?
SELECT
  Model_Name,
  COUNT(*) AS cars_sold,
  SUM(Purchase_Price) AS revenue,
  ROUND(AVG(Purchase_Price)) AS avg_price
FROM Norvale_Project
GROUP BY Model_Name
ORDER BY revenue DESC
LIMIT 5;

-- 5. Do we sell more budget, mid-range or premium cars?
SELECT
  CASE
    WHEN Purchase_Price < 25000 THEN 'Budget (under £25k)'
    WHEN Purchase_Price < 35000 THEN 'Mid-range (£25k to under £35k)'
    ELSE 'Premium (£35k and over)'
  END AS price_band,
  COUNT(*) AS cars_sold,
  SUM(Purchase_Price) AS revenue
FROM Norvale_Project
GROUP BY price_band
ORDER BY cars_sold DESC;

-- 6. Which day of the week sells best?
SELECT
  CASE strftime('%w', Purchase_Date)
    WHEN '0' THEN 'Sunday'
    WHEN '1' THEN 'Monday'
    WHEN '2' THEN 'Tuesday'
    WHEN '3' THEN 'Wednesday'
    WHEN '4' THEN 'Thursday'
    WHEN '5' THEN 'Friday'
    ELSE 'Saturday'
  END AS weekday,
  COUNT(*) AS cars_sold,
  SUM(Purchase_Price) AS revenue
FROM Norvale_Project
GROUP BY weekday
ORDER BY revenue DESC;
