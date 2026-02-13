								                        -- AD-HOC-SQL-CHALLENGE --
-- Author : Biswajit Sasmal   
-- Date : 11th February , 2026 
-- Start SQL Query
-- ===============================================================================================================================                                                   
-- Request 1:- 
/*
Provide the list of markets in which customer  "Atliq  Exclusive"  operates its 
business in the  APAC  region. 
*/
-- SQL Code:
select 
    distinct market as market_list
from dim_customer 
where customer = 'AtliQ Exclusive' 
      and region = 'APAC';
-- Request 2: -
/*
What is the percentage of unique product increase in 2021 vs. 2020? The 
final output contains these fields, 
unique_products_2020 
unique_products_2021 
percentage_chg 
*/ 
-- SQL Code:
select
     unique_products_2020 , 
     unique_products_2021,
     round((unique_products_2021 - unique_products_2020)*100 / unique_products_2020 , 2) as percentage_chg 
from (select
		  count(case when cost_year = 2020 then product_code else null end) as unique_products_2020,
		  count(case when cost_year = 2021 then product_code else null end) as unique_products_2021
	  from fact_manufacturing_cost) as t; 

-- Request 3: -
/*
Provide a report with all the unique product counts for each  segment  and 
sort them in descending order of product counts. The final output contains 
2 fields, 
segment 
product_count 
*/ 
-- SQL Code:
select
     segment,
     count(product_code) as product_count
from dim_product
group by segment
order by product_count desc;

-- Request 4: -  
/*
Follow-up: Which segment had the most increase in unique products in 
2021 vs 2020? The final output contains these fields, 
segment 
product_count_2020 
product_count_2021 
difference 
*/
-- SQL Code:
select
    segment,
    product_count_2020,
    product_count_2021,
    (product_count_2021 - product_count_2020 ) as difference
from (select
			 p.segment,
			 count(case when fmc.cost_year = 2020 then fmc.product_code else null end ) as product_count_2020,
			 count(case when fmc.cost_year = 2021 then fmc.product_code else null end ) as product_count_2021
		from dim_product as p
		join fact_manufacturing_cost as fmc on p.product_code = fmc.product_code
		group by p.segment ) as t 
order by difference desc
limit 1; 

-- Request 5: - 
/*
Get the products that have the highest and lowest manufacturing costs. 
The final output should contain these fields, 
product_code 
product 
manufacturing_cost
*/
-- SQL Code:
with product_manufacturing_cost_info as
(select
      distinct p.product,
      p.product_code,
      fmc.manufacturing_cost
from dim_product as p
join fact_manufacturing_cost as fmc on p.product_code = fmc.product_code      
where fmc.manufacturing_cost = (select min(manufacturing_cost) from fact_manufacturing_cost)
union
select
      distinct p.product,
      p.product_code,
      fmc.manufacturing_cost
from dim_product as p
join fact_manufacturing_cost as fmc on p.product_code = fmc.product_code      
where fmc.manufacturing_cost = (select max(manufacturing_cost) from fact_manufacturing_cost)
)
select
      product_code,
      product,
      manufacturing_cost
from product_manufacturing_cost_info ; 

-- Request 6: - 
/*
Generate a report which contains the top 5 customers who received an 
average high  pre_invoice_discount_pct  for the  fiscal  year 2021  and in the 
Indian  market. The final output contains these fields, 
customer_code 
customer 
average_discount_percentage 
*/  
-- SQL Code:
select
     c.customer_code,
     c.customer,
     round(pid.pre_invoice_discount_pct * 100 , 2) as average_discount_percentage
from dim_customer as c
join fact_pre_invoice_deductions as pid on c.customer_code = pid.customer_code
where pid.fiscal_year = 2021 and c.market = 'India'
order by average_discount_percentage desc
limit 5 ; 

-- Request 7:- 
/*
Get the complete report of the Gross sales amount for the customer  “Atliq 
Exclusive”  for each month.This analysis helps to  get an idea of low and 
high-performing months and take strategic decisions. 
The final report contains these columns: 
Month 
Year 
Gross sales Amount 
*/
-- SQL Code:
select
      month_name as month,
      fiscal_year as year,
      gross_sales_mln as gross_sales_amount
from (select
		  fs.fiscal_year,
		  monthname(fs.date) as month_name,
          date_add(fs.date  , interval 4 month) as fiscal_month,
		  round(sum(fs.sold_quantity * fgp.gross_price) / 1000000 , 2) as gross_sales_mln
	from fact_sales_monthly as fs
	join fact_gross_price as fgp 
	   on fs.product_code = fgp.product_code 
	   and fs.fiscal_year = fgp.fiscal_year
	where fs.customer_code in (select 
									 customer_code 
							 from dim_customer  
								 where customer = "AtliQ Exclusive")   
	group by fs.fiscal_year , monthname(fs.date) , date_add(fs.date , interval 4 month) ) as t
order by year asc , fiscal_month asc ;

-- Request 8:-
/*
In which quarter of 2020, got the maximum total_sold_quantity? The final 
output contains these fields sorted by the total_sold_quantity, 
Quarter 
total_sold_quantity 
*/
-- SQL Code:
select
     concat("Q" , quarter(date_add(date , interval 4 month))) as fiscal_quarter,
     round(sum(sold_quantity)/ 1000000 , 2) as quantity_sold_mln
from fact_sales_monthly 
where fiscal_year = 2020
group by concat("Q" , quarter(date_add(date , interval 4 month))) 
order by quantity_sold_mln desc
limit 1 ;   

-- Request 9: - 
/*
Which channel helped to bring more gross sales in the fiscal year 2021 
and the percentage of contribution?  The final output  contains these fields, 
channel 
gross_sales_mln 
percentage 
*/ 
-- SQL Code:
select
     channel,
     round(gross_sales / 1000000 , 2) as gross_sales_mln,
     round(gross_sales * 100 / sum(gross_sales) over() , 2) as percentage_contribution
from (select
		 c.channel,
		 round(sum(fs.sold_quantity * fgp.gross_price) , 2) as gross_sales
	from dim_customer as c
	join fact_sales_monthly as fs on c.customer_code = fs.customer_code
	join fact_gross_price as fgp 
	   on fs.product_code = fgp.product_code
	   and fs.fiscal_year = fgp.fiscal_year
	where fs.fiscal_year = 2021
	group by c.channel ) as t  
order by gross_sales_mln desc
limit 1 ;

-- Request 10: - 
/*
Get the Top 3 products in each division that have a high 
total_sold_quantity in the fiscal_year 2021? The final output contains these 
fields, 
division 
product_code 
product 
total_sold_quantity 
rank_order 
*/
-- SQL Code:
select
    division,
    product_code,
    product,
    total_quantity_sold,
    rank_order
from (select
		 p.division,
		 p.product_code,
		 p.product,
		 sum(fs.sold_quantity) as total_quantity_sold,
		 dense_rank() over(partition by p.division order by sum(fs.sold_quantity) desc) as rank_order
	from dim_product as p
	join fact_sales_monthly as fs on p.product_code = fs.product_code
	where fs.fiscal_year = 2021
	group by p.division, p.product_code, p.product ) as t
where rank_order <= 3 ;    

-- Last Update : 11th February , 2026      
-- End SQL Query
-- =========================================================================================================================
  
