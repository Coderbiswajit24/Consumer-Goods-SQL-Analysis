# 📊 Consumer Goods Ad-Hoc SQL Analysis Project
## 📋 Table of Contents
 
- [📌 Project Overview](#-project-overview)
- [🎯 Problem Statement](#-problem-statement)
- [📋 Project Task](#-project-task)
- [🏢 Project Domain](#-project-domain)
- [🛠️ Tools & Technologies Used](#️-tools--technologies-used)
- [📁 Project Structure](#-project-structure)
- [🔍 Business Questions Analyzed](#-business-questions-analyzed)
- [💡 Key Insights](#-key-insights)
- [🎯 Strategic Recommendations](#-strategic-recommendations)
- [🚀 How to Use This Project](#-how-to-use-this-project)
- [📚 Key Learnings](#-key-learnings)
- [🎬 Video Presentation](#-video-presentation)
- [🏆 Credits & Acknowledgements](#-credits--acknowledgements)
- [📧 Contact](#-contact)
 
---

## 📌 Project Overview
AtliQ Hardware, a leading computer hardware manufacturer, needed insights from their sales data to make informed business decisions. This project analyzes 10 ad-hoc business questions using SQL queries to uncover key trends in products, customers, sales performance, and market presence.

## 🎯 Problem Statement
The management team at AtliQ Hardware required quick answers to critical business questions but lacked the technical expertise to extract insights from their database. This project provides data-driven answers to support strategic decision-making.

## 📋 Project Task
 
> 🎭 **Role:** Imagine yourself as the applicant for this data analyst position and complete the following tasks:
 
1. 📄 **Read the Requests** — Open `ad_hoc_sql_questions/ad-hoc-requests.pdf` which contains **10 ad-hoc business questions** that the management needs answers for.
 
2. 🛢️ **Write SQL Queries** — Run SQL queries on the AtliQ Hardware database to answer each of the 10 business requests.
 
3. 📊 **Build a Presentation** — Create a presentation to show your findings. Remember — the audience is **top-level management**, so keep it clear, visual, and to the point.
 
4. 🎥 **Be Creative** — An **audio or video presentation** carries extra weightage. Make it engaging!
 
---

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
- **Gross Sales Declined:** AtliQ Hardwares experiences significant sales decline in Q3 of FY2020 due to COVID-19 impact For AtliQ Exclusive Customer .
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

## 🎬 Video Presentation
 
> 📽️ Watch the full walkthrough of this project — SQL queries, insights, and recommendations explained visually.
 
[![Video Presentation](https://img.shields.io/badge/Watch%20Presentation-FF0000?style=for-the-badge&logo=youtube&logoColor=white)]()
  
---
## 🏆 Credits & Acknowledgements
 
This project was built as part of the **Codebasics Resume Project Challenge #6**, designed to help aspiring data analysts build real-world portfolio projects.
 
| 🙏 Credit | 💬 Details |
|-----------|-----------|
| **Challenge By** | [Codebasics](https://codebasics.io/) |
| **Challenge Link** | [Resume Project Challenge #6](https://codebasics.io/challenges/codebasics-resume-project-challenge/7) |
| **Dataset Source** | Provided by Codebasics for educational purposes |
| **Mentors** | Dhaval Patel & Hemanand Vadivel — Codebasics |
 
> 🎓 A huge thank you to the **Codebasics team** for creating this hands-on challenge that bridges the gap between learning SQL and applying it to real business scenarios!
 
[![Codebasics](https://img.shields.io/badge/Codebasics-Challenge%20%236-blue?style=for-the-badge&logo=youtube&logoColor=white)](https://codebasics.io/challenges/codebasics-resume-project-challenge/7)
 
---
## 📧 Contact

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/biswajitsasmal/)
[![Gmail](https://img.shields.io/badge/Gmail-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:biswajitsasmal.data@gmail.com)

---

⭐ If you found this project helpful, please give it a star!