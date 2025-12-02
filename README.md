#  Customer Churn Analysis using MySQL

##  Project Overview

This project focuses on analyzing **customer churn behavior** using **MySQL** to help businesses understand why customers leave their service. The analysis identifies churn patterns based on **subscription plans, city, revenue impact, and monthly trends**. This project simulates a **real-world telecom/OTT/business subscription scenario** and is designed for **data analyst and SQL developer roles**.

---

##  Business Objectives

* Identify **total churned customers**
* Calculate the **overall churn rate**
* Analyze **churn by city and plan type**
* Estimate **monthly revenue loss due to churn**
* Track **monthly churn trend**
* Identify **active vs churned customers**

---

##  Technologies Used

* **MySQL 8**
* **MySQL Workbench**
* **SQL (DDL, DML, Joins, Aggregate Functions, Subqueries)**

---

##  Database Schema

### 1 customers

Stores customer demographic details.

| Column Name | Data Type    |
| ----------- | ------------ |
| customer_id | INT (PK)     |
| name        | VARCHAR(100) |
| age         | INT          |
| gender      | VARCHAR(10)  |
| city        | VARCHAR(50)  |
| signup_date | DATE         |

---

### 2 subscriptions

Stores customer subscription and billing details.

| Column Name       | Data Type     |
| ----------------- | ------------- |
| subscription_id   | INT (PK)      |
| customer_id       | INT (FK)      |
| plan_type         | VARCHAR(50)   |
| monthly_charges   | DECIMAL(10,2) |
| subscription_date | DATE          |

---

### 3 churn_status

Tracks churn details.

| Column Name  | Data Type    |
| ------------ | ------------ |
| churn_id     | INT (PK)     |
| customer_id  | INT (FK)     |
| churn_date   | DATE         |
| churn_reason | VARCHAR(100) |

---

## Key Analysis Performed

* ✅ **Total Customers Count**
* ✅ **Total Churned Customers**
* ✅ **Overall Churn Rate**
* ✅ **Churn by Plan Type**
* ✅ **Churn by City**
* ✅ **Average Charges of Churned Users**
* ✅ **Active Customers List**
* ✅ **Revenue Lost Due to Churn**
* ✅ **Month-wise Churn Trend**

---

##  Sample Business Insights

* Premium plan customers show **higher churn due to cost**
* Churn is concentrated in **Mumbai and Chennai**
* The company is losing consistent revenue due to **monthly churn**
* Basic plan has **high retention compared to Premium**

---

##  How to Run This Project

1. Install **MySQL 8** and **MySQL Workbench**
2. Open Workbench → Create a **New SQL Tab**
3. Paste the entire `.sql` file
4. Execute the script step-by-step or fully
5. View results using SELECT queries

---

# Notes

## Q. What is Customer Churn?

**Answer:**
Customer churn refers to the percentage of customers who stop using a company’s product or service during a given time period.

---

## Q. How did you calculate churn rate in your project?

**Answer:**
I used a **LEFT JOIN between customers and churn_status** and calculated:

## Q. What SQL concepts did you use in this project?

✅ Joins
✅ Primary & Foreign Keys
✅ Aggregate functions (COUNT, AVG, SUM)
✅ Subqueries
✅ Group By & Order By
✅ Date functions (MONTH)

---

## Q. Why did you use LEFT JOIN for churn rate?

**Answer:**
LEFT JOIN ensures **all customers are counted**, including those who did **not churn**, which is necessary for accurate churn rate calculation.

---

## Q. How did you calculate revenue loss?

**Answer:**
By summing the `monthly_charges` of only churned customers:

```sql
SELECT SUM(monthly_charges) FROM churn_status JOIN subscriptions;
```

---

## Q. Which customers are considered active?

**Answer:**
Customers whose IDs do **not appear in the churn_status table**.

---

## Q. What business actions can be taken based on your analysis?

✅ Improve Premium plan pricing
✅ Target high-churn cities with retention offers
✅ Improve service quality
✅ Offer loyalty discounts

---

## Q. If the dataset grows to 10 million records, what will you do?

✅ Add indexes on `customer_id`
✅ Optimize joins
✅ Use partitioning
✅ Avoid unnecessary SELECT *

---

## Q. Difference between INNER JOIN and LEFT JOIN?

| INNER JOIN                    | LEFT JOIN                                 |
| ----------------------------- | ----------------------------------------- |
| Returns matching records only | Returns all left table records with NULLs |

---

## Q. Why should a company track churn?

**Answer:**
To improve **customer retention**, reduce **revenue loss**, enhance **customer satisfaction**, and increase **lifetime value**.

---


**Q: What did you learn from this project?**
✅ I learned how to convert raw business data into meaningful insights using SQL.

**Q: How does this project help your career?**
✅ It strengthened my data analysis skills and improved my understanding of real-world business KPIs.

**Q: Is this project industry relevant?**
✅ Yes, churn analysis is used in telecom, SaaS, OTT platforms, finance, and e-commerce.

---
