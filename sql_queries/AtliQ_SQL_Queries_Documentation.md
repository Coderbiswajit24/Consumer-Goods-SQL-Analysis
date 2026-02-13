# AtliQ Business Intelligence - SQL Queries Documentation

## Table of Contents
1. [Request 1: APAC Markets for AtliQ Exclusive](#request-1)
2. [Request 2: Product Growth Analysis (2020 vs 2021)](#request-2)
3. [Request 3: Product Count by Segment](#request-3)
4. [Request 4: Segment with Highest Product Growth](#request-4)
5. [Request 5: Extreme Manufacturing Costs](#request-5)
6. [Request 6: Top 5 Customers by Discount](#request-6)
7. [Request 7: Monthly Gross Sales for AtliQ Exclusive](#request-7)
8. [Request 8: Best Performing Quarter in 2020](#request-8)
9. [Request 9: Top Sales Channel in 2021](#request-9)
10. [Request 10: Top 3 Products per Division](#request-10)

---

## Request 1: APAC Markets for AtliQ Exclusive {#request-1}

### Business Question
*"Provide the list of markets in which customer 'AtliQ Exclusive' operates its business in the APAC region."*

### SQL Query
```sql
SELECT 
    DISTINCT market AS market_list
FROM dim_customer 
WHERE customer = 'AtliQ Exclusive' 
      AND region = 'APAC';
```

### Step-by-Step Explanation

**Step 1: SELECT DISTINCT market**
- We select the `market` column from our customer table
- `DISTINCT` ensures we get each market name only once (no duplicates)
- We rename it as `market_list` for clarity in our output

**Step 2: FROM dim_customer**
- We're looking at the `dim_customer` table which contains customer information

**Step 3: WHERE customer = 'AtliQ Exclusive'**
- First filter: We only want rows where the customer is 'AtliQ Exclusive'

**Step 4: AND region = 'APAC'**
- Second filter: We only want markets in the APAC (Asia-Pacific) region

### Result
A list of unique markets where AtliQ Exclusive operates in the APAC region.

---

## Request 2: Product Growth Analysis (2020 vs 2021) {#request-2}

### Business Question
*"What is the percentage of unique product increase in 2021 vs. 2020?"*

### SQL Query
```sql
SELECT
     unique_products_2020, 
     unique_products_2021,
     ROUND((unique_products_2021 - unique_products_2020) * 100 / unique_products_2020, 2) AS percentage_chg 
FROM (
    SELECT
      COUNT(CASE WHEN cost_year = 2020 THEN product_code ELSE NULL END) AS unique_products_2020,
      COUNT(CASE WHEN cost_year = 2021 THEN product_code ELSE NULL END) AS unique_products_2021
    FROM fact_manufacturing_cost
) AS t;
```

### Step-by-Step Explanation

**Inner Query (Subquery)**

**Step 1: COUNT(CASE WHEN cost_year = 2020...)**
- This is a conditional count
- `CASE WHEN cost_year = 2020 THEN product_code ELSE NULL END`
  - If the year is 2020, count this product
  - If not, return NULL (which COUNT ignores)
- This gives us the total unique products in 2020

**Step 2: COUNT(CASE WHEN cost_year = 2021...)**
- Same logic as above, but for 2021
- Counts all unique products in 2021

**Step 3: FROM fact_manufacturing_cost**
- We get this data from the manufacturing cost table

**Outer Query**

**Step 4: Calculate percentage_chg**
- Formula: `(New - Old) * 100 / Old`
- `(unique_products_2021 - unique_products_2020)` = difference
- Multiply by 100 and divide by 2020 count to get percentage
- `ROUND(..., 2)` rounds to 2 decimal places

### Result
Shows how many products were in each year and the percentage increase.

---

## Request 3: Product Count by Segment {#request-3}

### Business Question
*"Provide a report with all the unique product counts for each segment and sort them in descending order of product counts."*

### SQL Query
```sql
SELECT
     segment,
     COUNT(product_code) AS product_count
FROM dim_product
GROUP BY segment
ORDER BY product_count DESC;
```

### Step-by-Step Explanation

**Step 1: SELECT segment**
- Select the segment column (e.g., Notebook, Desktop, Accessories)

**Step 2: COUNT(product_code)**
- Count how many products exist in each segment
- Rename as `product_count` for clarity

**Step 3: FROM dim_product**
- Get data from the product dimension table

**Step 4: GROUP BY segment**
- Group all products by their segment
- This combines all products in the same segment together
- The COUNT function then counts products in each group

**Step 5: ORDER BY product_count DESC**
- Sort the results from highest to lowest product count
- DESC = descending order (largest first)

### Result
A ranked list showing which segments have the most products.

---

## Request 4: Segment with Highest Product Growth {#request-4}

### Business Question
*"Which segment had the most increase in unique products in 2021 vs 2020?"*

### SQL Query
```sql
SELECT
    segment,
    product_count_2020,
    product_count_2021,
    (product_count_2021 - product_count_2020) AS difference
FROM (
    SELECT
         p.segment,
         COUNT(CASE WHEN fmc.cost_year = 2020 THEN fmc.product_code ELSE NULL END) AS product_count_2020,
         COUNT(CASE WHEN fmc.cost_year = 2021 THEN fmc.product_code ELSE NULL END) AS product_count_2021
    FROM dim_product AS p
    JOIN fact_manufacturing_cost AS fmc ON p.product_code = fmc.product_code
    GROUP BY p.segment
) AS t 
ORDER BY difference DESC
LIMIT 1;
```

### Step-by-Step Explanation

**Inner Query (Subquery)**

**Step 1: FROM dim_product AS p**
- Start with the product table (aliased as 'p')

**Step 2: JOIN fact_manufacturing_cost AS fmc**
- Join with manufacturing cost table (aliased as 'fmc')
- Match rows where product_code is the same in both tables

**Step 3: COUNT(CASE WHEN fmc.cost_year = 2020...)**
- Count products that existed in 2020 for each segment

**Step 4: COUNT(CASE WHEN fmc.cost_year = 2021...)**
- Count products that existed in 2021 for each segment

**Step 5: GROUP BY p.segment**
- Do all the above counting separately for each segment

**Outer Query**

**Step 6: Calculate difference**
- Subtract 2020 count from 2021 count to see growth

**Step 7: ORDER BY difference DESC**
- Sort so the segment with most growth appears first

**Step 8: LIMIT 1**
- Only show the top result (the segment with highest growth)

### Result
The segment that added the most new products between 2020 and 2021.

---

## Request 5: Extreme Manufacturing Costs {#request-5}

### Business Question
*"Get the products that have the highest and lowest manufacturing costs."*

### SQL Query
```sql
WITH product_manufacturing_cost_info AS (
    -- Products with MINIMUM cost
    SELECT
          DISTINCT p.product,
          p.product_code,
          fmc.manufacturing_cost
    FROM dim_product AS p
    JOIN fact_manufacturing_cost AS fmc ON p.product_code = fmc.product_code      
    WHERE fmc.manufacturing_cost = (SELECT MIN(manufacturing_cost) FROM fact_manufacturing_cost)
    
    UNION
    
    -- Products with MAXIMUM cost
    SELECT
          DISTINCT p.product,
          p.product_code,
          fmc.manufacturing_cost
    FROM dim_product AS p
    JOIN fact_manufacturing_cost AS fmc ON p.product_code = fmc.product_code      
    WHERE fmc.manufacturing_cost = (SELECT MAX(manufacturing_cost) FROM fact_manufacturing_cost)
)
SELECT
      product_code,
      product,
      manufacturing_cost
FROM product_manufacturing_cost_info;
```

### Step-by-Step Explanation

**Step 1: WITH clause (CTE - Common Table Expression)**
- Creates a temporary result set named `product_manufacturing_cost_info`
- Think of it as a temporary table we can reference later

**First Part: Minimum Cost Products**

**Step 2: Subquery - (SELECT MIN(manufacturing_cost)...)**
- Finds the absolute lowest manufacturing cost in the entire table

**Step 3: WHERE fmc.manufacturing_cost = (subquery)**
- Only get products where cost equals that minimum value

**Step 4: JOIN to get product details**
- Connect manufacturing cost data with product information
- Get the product name and code

**Step 5: UNION**
- Combines results from two queries
- Stacks the minimum cost products with maximum cost products

**Second Part: Maximum Cost Products**

**Step 6: Same logic as minimum, but using MAX()**
- Finds products with the highest manufacturing cost

**Final Query**

**Step 7: SELECT from the CTE**
- Retrieve all columns from our temporary result
- Shows both the cheapest and most expensive products to manufacture

### Result
Two rows: one product with lowest cost, one with highest cost.

---

## Request 6: Top 5 Customers by Discount {#request-6}

### Business Question
*"Generate a report which contains the top 5 customers who received an average high pre_invoice_discount_pct for the fiscal year 2021 and in the Indian market."*

### SQL Query
```sql
SELECT
     c.customer_code,
     c.customer,
     ROUND(pid.pre_invoice_discount_pct * 100, 2) AS average_discount_percentage
FROM dim_customer AS c
JOIN fact_pre_invoice_deductions AS pid ON c.customer_code = pid.customer_code
WHERE pid.fiscal_year = 2021 AND c.market = 'India'
ORDER BY average_discount_percentage DESC
LIMIT 5;
```

### Step-by-Step Explanation

**Step 1: FROM dim_customer AS c**
- Start with the customer dimension table

**Step 2: JOIN fact_pre_invoice_deductions AS pid**
- Connect customer info with their discount data
- Match using customer_code

**Step 3: WHERE pid.fiscal_year = 2021**
- Filter 1: Only look at fiscal year 2021

**Step 4: AND c.market = 'India'**
- Filter 2: Only Indian market customers

**Step 5: ROUND(pid.pre_invoice_discount_pct * 100, 2)**
- The discount is stored as a decimal (e.g., 0.15)
- Multiply by 100 to convert to percentage (15%)
- Round to 2 decimal places (15.34%)

**Step 6: ORDER BY average_discount_percentage DESC**
- Sort from highest discount to lowest

**Step 7: LIMIT 5**
- Only show the top 5 customers

### Result
The 5 Indian customers who received the highest discounts in 2021.

---

## Request 7: Monthly Gross Sales for AtliQ Exclusive {#request-7}

### Business Question
*"Get the complete report of the Gross sales amount for the customer 'Atliq Exclusive' for each month. This analysis helps to get an idea of low and high-performing months and take strategic decisions."*

### SQL Query
```sql
SELECT
      month_name AS month,
      fiscal_year AS year,
      gross_sales_mln AS gross_sales_amount
FROM (
    SELECT
          fs.fiscal_year,
          MONTHNAME(fs.date) AS month_name,
          DATE_ADD(fs.date, INTERVAL 4 MONTH) AS fiscal_month,
          ROUND(SUM(fs.sold_quantity * fgp.gross_price) / 1000000, 2) AS gross_sales_mln
    FROM fact_sales_monthly AS fs
    JOIN fact_gross_price AS fgp 
       ON fs.product_code = fgp.product_code 
       AND fs.fiscal_year = fgp.fiscal_year
    WHERE fs.customer_code IN (
        SELECT customer_code 
        FROM dim_customer  
        WHERE customer = "AtliQ Exclusive"
    )   
    GROUP BY fs.fiscal_year, MONTHNAME(fs.date), DATE_ADD(fs.date, INTERVAL 4 MONTH)
) AS t
ORDER BY year ASC, fiscal_month ASC;
```

### Step-by-Step Explanation

**Inner Query (Subquery)**

**Step 1: Identify AtliQ Exclusive customers**
- Subquery in WHERE clause finds all customer_codes for "AtliQ Exclusive"

**Step 2: JOIN sales with pricing**
- Connect monthly sales data with gross price data
- Match on both product_code AND fiscal_year

**Step 3: MONTHNAME(fs.date)**
- Extract month name from date (e.g., "January", "February")

**Step 4: DATE_ADD(fs.date, INTERVAL 4 MONTH)**
- Adjusts for fiscal calendar (fiscal year might start in April, not January)
- Adds 4 months to calendar date to get fiscal month
- This helps with proper sorting

**Step 5: Calculate gross sales**
- `fs.sold_quantity * fgp.gross_price` = sales for each transaction
- `SUM(...)` = total all transactions
- Divide by 1,000,000 to show in millions
- `ROUND(..., 2)` = round to 2 decimal places

**Step 6: GROUP BY**
- Group by year, month, and fiscal month
- This aggregates all sales within each month

**Outer Query**

**Step 7: ORDER BY year ASC, fiscal_month ASC**
- Sort chronologically by year first, then by fiscal month
- ASC = ascending (oldest to newest)

### Result
Monthly sales figures for AtliQ Exclusive, showing trends over time.

---

## Request 8: Best Performing Quarter in 2020 {#request-8}

### Business Question
*"In which quarter of 2020, got the maximum total_sold_quantity?"*

### SQL Query
```sql
SELECT
     CONCAT("Q", QUARTER(DATE_ADD(date, INTERVAL 4 MONTH))) AS fiscal_quarter,
     ROUND(SUM(sold_quantity) / 1000000, 2) AS quantity_sold_mln
FROM fact_sales_monthly 
WHERE fiscal_year = 2020
GROUP BY CONCAT("Q", QUARTER(DATE_ADD(date, INTERVAL 4 MONTH))) 
ORDER BY quantity_sold_mln DESC
LIMIT 1;
```

### Step-by-Step Explanation

**Step 1: WHERE fiscal_year = 2020**
- Filter to only include 2020 data

**Step 2: DATE_ADD(date, INTERVAL 4 MONTH)**
- Adjust calendar date to fiscal date (add 4 months)
- Example: If calendar is January, fiscal might be May

**Step 3: QUARTER(...)**
- Extract the quarter number from the fiscal date
- Returns 1, 2, 3, or 4

**Step 4: CONCAT("Q", ...)**
- Adds "Q" in front of the number
- Creates labels like "Q1", "Q2", "Q3", "Q4"

**Step 5: SUM(sold_quantity) / 1000000**
- Add up all quantities sold in each quarter
- Divide by million to show in millions of units
- Round to 2 decimal places

**Step 6: GROUP BY fiscal_quarter**
- Group all sales by their quarter
- Creates 4 groups (Q1, Q2, Q3, Q4)

**Step 7: ORDER BY quantity_sold_mln DESC**
- Sort from highest sales to lowest

**Step 8: LIMIT 1**
- Only show the top quarter (the one with most sales)

### Result
The quarter in 2020 that had the highest sales volume.

---

## Request 9: Top Sales Channel in 2021 {#request-9}

### Business Question
*"Which channel helped to bring more gross sales in the fiscal year 2021 and the percentage of contribution?"*

### SQL Query
```sql
SELECT
     channel,
     ROUND(gross_sales / 1000000, 2) AS gross_sales_mln,
     ROUND(gross_sales * 100 / SUM(gross_sales) OVER(), 2) AS percentage_contribution
FROM (
    SELECT
         c.channel,
         ROUND(SUM(fs.sold_quantity * fgp.gross_price), 2) AS gross_sales
    FROM dim_customer AS c
    JOIN fact_sales_monthly AS fs ON c.customer_code = fs.customer_code
    JOIN fact_gross_price AS fgp 
       ON fs.product_code = fgp.product_code
       AND fs.fiscal_year = fgp.fiscal_year
    WHERE fs.fiscal_year = 2021
    GROUP BY c.channel
) AS t  
ORDER BY gross_sales_mln DESC
LIMIT 1;
```

### Step-by-Step Explanation

**Inner Query (Subquery)**

**Step 1: Join three tables**
- `dim_customer` → customer information including channel
- `fact_sales_monthly` → sales transactions
- `fact_gross_price` → pricing information

**Step 2: WHERE fs.fiscal_year = 2021**
- Filter to only 2021 data

**Step 3: Calculate gross_sales**
- `fs.sold_quantity * fgp.gross_price` = revenue per transaction
- `SUM(...)` = total revenue for all transactions
- Do this separately for each channel

**Step 4: GROUP BY c.channel**
- Aggregate all sales by channel (e.g., Retailer, Direct, Distributor)

**Outer Query**

**Step 5: Convert to millions**
- `gross_sales / 1000000` = show in millions
- Makes large numbers easier to read

**Step 6: Calculate percentage contribution**
- `SUM(gross_sales) OVER()` = total sales across ALL channels (window function)
- `gross_sales * 100 / total` = this channel's percentage
- Shows what % of total sales came from this channel

**Step 7: ORDER BY gross_sales_mln DESC**
- Sort from highest sales to lowest

**Step 8: LIMIT 1**
- Show only the top channel

### Result
The sales channel that generated the most revenue in 2021 and its contribution percentage.

---

## Request 10: Top 3 Products per Division {#request-10}

### Business Question
*"Get the Top 3 products in each division that have a high total_sold_quantity in the fiscal_year 2021?"*

### SQL Query
```sql
SELECT
    division,
    product_code,
    product,
    total_quantity_sold,
    rank_order
FROM (
    SELECT
         p.division,
         p.product_code,
         p.product,
         SUM(fs.sold_quantity) AS total_quantity_sold,
         DENSE_RANK() OVER(PARTITION BY p.division ORDER BY SUM(fs.sold_quantity) DESC) AS rank_order
    FROM dim_product AS p
    JOIN fact_sales_monthly AS fs ON p.product_code = fs.product_code
    WHERE fs.fiscal_year = 2021
    GROUP BY p.division, p.product_code, p.product
) AS t
WHERE rank_order <= 3;
```

### Step-by-Step Explanation

**Inner Query (Subquery)**

**Step 1: JOIN products with sales**
- Connect product information with sales data

**Step 2: WHERE fs.fiscal_year = 2021**
- Only look at 2021 sales

**Step 3: SUM(fs.sold_quantity)**
- Add up total quantity sold for each product

**Step 4: GROUP BY division, product_code, product**
- Calculate total sales for each individual product

**Step 5: DENSE_RANK() OVER(PARTITION BY p.division...)**
- This is a **window function** - let me break it down:
  
  **PARTITION BY p.division**
  - Divide all products into groups by their division
  - Create separate rankings for each division
  
  **ORDER BY SUM(fs.sold_quantity) DESC**
  - Within each division, rank products by sales (highest first)
  
  **DENSE_RANK()**
  - Assign ranking: 1st place = 1, 2nd place = 2, 3rd place = 3
  - "Dense" means no gaps in ranking if there are ties

**Outer Query**

**Step 6: WHERE rank_order <= 3**
- Filter to only show products ranked 1, 2, or 3
- This gives us top 3 products in EACH division

### Result
Top 3 best-selling products from each division in 2021.

---

## Key SQL Concepts Used

### 1. **JOIN Operations**
- Combines data from multiple tables based on common columns
- Example: `JOIN fact_sales ON product_code`

### 2. **CASE Statements**
- Conditional logic within SQL
- Example: `CASE WHEN year = 2020 THEN product ELSE NULL END`

### 3. **Aggregate Functions**
- COUNT(), SUM(), MIN(), MAX(), AVG()
- Performs calculations on groups of rows

### 4. **GROUP BY**
- Groups rows that have the same values
- Used with aggregate functions

### 5. **Window Functions**
- Performs calculations across rows related to current row
- Example: `SUM() OVER()`, `DENSE_RANK() OVER()`

### 6. **Subqueries**
- Queries nested inside other queries
- Can be in SELECT, FROM, or WHERE clauses

### 7. **CTEs (Common Table Expressions)**
- WITH clause creates temporary named result sets
- Makes complex queries more readable

### 8. **UNION**
- Combines results from multiple SELECT statements
- Stacks rows on top of each other

---

## Database Schema Overview

### Dimension Tables (Reference Data)
- **dim_customer**: Customer information (name, region, market, channel)
- **dim_product**: Product information (name, segment, division)

### Fact Tables (Transactional Data)
- **fact_sales_monthly**: Monthly sales transactions
- **fact_gross_price**: Product pricing by fiscal year
- **fact_manufacturing_cost**: Product manufacturing costs
- **fact_pre_invoice_deductions**: Customer discount information

---

## Best Practices Demonstrated

✅ **Use meaningful aliases** (AS customer_count, AS t, etc.)  
✅ **Comment your code** to explain business logic  
✅ **Format numbers appropriately** (ROUND for decimals, divide by million)  
✅ **Filter early** (WHERE clauses before joins when possible)  
✅ **Use CTEs** for complex queries to improve readability  
✅ **Consistent naming** (snake_case for columns)  
✅ **Proper indentation** for nested queries  

---

## Glossary of Terms

- **Fiscal Year**: A 12-month period used for accounting (may differ from calendar year)
- **APAC**: Asia-Pacific region
- **Gross Sales**: Total revenue before deductions
- **Pre-invoice Discount**: Discount given before invoice is created
- **Manufacturing Cost**: Cost to produce a product
- **Channel**: Method of distribution (Retailer, Direct, Distributor)
- **Segment**: Product category (Notebook, Desktop, etc.)
- **Division**: Broader product grouping

---

*Document created for AtliQ Business Intelligence SQL Analysis*  
*Last Updated: February 2026*
