# O2C Analytics

SQL analysis on an order-to-cash dataset: customers, invoices, payments, deductions and credits.

## Week 1 - SQL queries and data checks

- week01.sql - core queries on AR data: filtering, sorting, counts, date ranges, plus data quality checks (NULL vs blank reason codes, status value consistency, missing credit references, boundary amounts)
- week01_challenge.sql - six AR business questions, including largest open deductions with no reason code, resolved-invalid deduction count, invoices due in October above 1 lakh, and customers on the longest payment terms

## Week 2 - Grouping and summaries

- week02.sql - deduction counts and totals by reason code and by customer, customers with 12 or more deductions (HAVING), and NULL reason codes labelled as (blank) using CASE

- week02_case_practice.sql - CASE practice: amount bands, invoice size bands, status labels, and a reconciliation check

- week02_challenge.sql - deductions deep-dive: totals by customer and reason code, pairs with 3 or more deductions, open deductions by reason, open vs closed per reason, reasons with an average above 15,000, and a check that totals add up to 260

## Week 3 - JOINs

- week03.sql - open invoices (no payment) using LEFT JOIN and IS NULL, open count and value, deductions with customer names and original invoice amounts (3-table JOIN), and open invoice value by region

- week03_awkward_cases.sql - JOIN checks: duplicate payments, row counts after a join, partly paid invoices with remaining balance (ties out to total deductions), and orphan payments

- week03_challenge.sql - open AR snapshot: unpaid invoices and deductions per customer, customers with unpaid value above 20 lakh, partly paid balances by region (ties out to total deductions), and deductions with due date and region
