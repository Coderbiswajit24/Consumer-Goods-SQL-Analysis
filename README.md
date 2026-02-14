# 📊 Consumer Goods Ad-Hoc SQL Analysis Project

## 📌 Project Overview
AtliQ Hardware, a leading computer hardware manufacturer, needed insights from their sales data to make informed business decisions. This project analyzes 10 ad-hoc business questions using SQL queries to uncover key trends in products, customers, sales performance, and market presence.

## 🎯 Problem Statement
The management team at AtliQ Hardware required quick answers to critical business questions but lacked the technical expertise to extract insights from their database. This project provides data-driven answers to support strategic decision-making.

## 🏢 Project Domain

**Industry:** Consumer Electronics & Hardware Manufacturing  
**Business Area:** Sales Analytics & Market Intelligence  
**Company Profile:** AtliQ Hardware - B2B hardware supplier across the world

## 🛠️ Tools & Technologies Used
- **MySQL** - Database querying and analysis
- **Git & Github** - For Version Control & Storing the Repository on Cloud
- **PowerPoint** - Presentation of insights

## 📁 Project Structure
```
├── README.md
├── sql_queries/
│   ├── AtliQ_Business_questions_sql_queries.sql
│   └── AtliQ_SQL_Queries_Documentation.md
├── csv_reports/
│   ├── Atliq_Exclusive_APAC_Region_Market_List.csv
│   ├── Atliq_segment_wise_product_count_report.csv
│   ├── atliq_fiscal_year_2021_channel_wise_gross_sales_report.csv
│   └── [7 more CSV reports]
├── dataset/
│   └── Metadata.txt
├── presentation/
│   └── consumer_goods_ad-hoc_insights_presentation.pptx
├── screenshots/
│   └── atliq_hardware_db_model.png
└── ad_hoc_sql_questions/
    └── ad-hoc-requests.pdf
```

## 🔍 Business Questions Analyzed

1. List of markets where "Atliq Exclusive" operates in the APAC region
2. Percentage increase in unique products (2020 vs 2021)
3. Product count by segment (sorted by count)
4. Segment with the most product increase (2020 vs 2021)
5. Products with highest and lowest manufacturing costs
6. Top 5 customers with highest average pre-invoice discount (India, FY 2021)
7. Monthly gross sales for "Atliq Exclusive" customer
8. Quarter with maximum total sold quantity (FY 2020)
9. Channel-wise gross sales contribution (FY 2021)
10. Top 3 products by division (total sold quantity in FY 2021)

## 💡 Key Insights

- **Market Presence:** AtliQ Exclusive operates in 8 APAC countries, establishing strong regional presence
- **Product Growth:** 36.33% increase in unique products (245 → 334) from 2020 to 2021
- **Segment Leaders:** Notebooks dominate with 129 products (33%), followed by Accessories (29%) and Peripherals (21%)
- **Explosive Growth:** Desktop segment showed 214% growth (7 → 22 products)
- **Revenue Distribution:** Retailers drive 73% of gross sales (1,219M USD) in FY 2021
- **Seasonal Pattern:** Q3 experiences significant sales decline due to COVID-19 impact
- **Bestsellers:** Pen drives lead Network & Storage division; mice dominate Peripherals & Accessories

## 🎯 Strategic Recommendations

**1. Capitalize on Desktop Segment Growth**  
Accelerate product development in Desktop category (214% growth) by allocating 30-40% more R&D resources to capture work-from-home market momentum.

**2. Optimize Retailer Channel Strategy**  
Strengthen partnerships with top retailers (73% of sales) through tiered discount structures while developing direct channels to diversify revenue streams.

**3. Expand High-Velocity Product Lines**  
Increase safety stock for bestsellers (pen drives, mice, laptops) by 25-30% and introduce 15-20 new SKUs to maximize revenue from proven demand.

**4. Develop Underperforming Segments**  
Invest in Storage, Desktop, and Networking categories through market research to identify high-potential niches aligned with industry trends.

## 📊 Sample Query Result

**Question:** Which segment had the most increase in unique products in 2021 vs 2020?

**Answer:** Accessories segment (+34 products, 49.27% increase)

## 🚀 How to Use This Project

1. **Database Setup:**
   - Download `atliq_hardware_db.sql` from [Codebasics Challenge](https://codebasics.io/challenges/codebasics-resume-project-challenge/7)
   - Import into MySQL Workbench

2. **Run Queries:**
   - Open `sql_queries/AtliQ_Business_questions_sql_queries.sql`
   - Execute queries sequentially

3. **View Results:**
   - Check `csv_reports/` folder for output data
   - Review `presentation/`folder for visual insights

## 📚 Key Learnings

- Advanced SQL techniques (JOINs, CTEs, Window Functions, Subqueries)
- Business metrics calculation (percentage change, rankings, aggregations)
- Data-driven decision making and insight generation
- Professional documentation and presentation skills

## 📧 Contact

**LinkedIn:** https://www.linkedin.com/in/biswajitsasmal/  
**Email:** biswajitsasmal.data@gmail.com 

---

⭐ If you found this project helpful, please give it a star!