# Data Dictionary

This document describes the main tables, columns, and views used in the Trading Company Accounting & Inventory SQL Project.

## Overview

The database is designed for a trading company that imports and sells computer hardware products such as RAM, SSDs, flash drives, and storage devices.

The main purpose of this database is to track:

- Products
- Customers
- Suppliers
- Purchases
- Sales
- Inventory movements
- Expenses
- Salary payments
- Simple profit/loss reports

---

## employees

Stores company employee information.

| Column | Data Type | Description |
|---|---|---|
| employee_id | SERIAL / INTEGER | Unique employee identifier |
| full_name | VARCHAR | Employee full name |
| role | VARCHAR | Employee role such as Accountant, Warehouse Manager, or Sales Expert |
| monthly_salary | NUMERIC | Employee monthly salary |
| hire_date | DATE | Employee hire date |

---

## products

Stores product information.

| Column | Data Type | Description |
|---|---|---|
| product_id | SERIAL / INTEGER | Unique product identifier |
| product_name | VARCHAR | Product name |
| category | VARCHAR | Product category such as RAM, SSD, or Flash |
| brand | VARCHAR | Product brand |
| unit | VARCHAR | Product measurement unit, such as pcs |

---

## customers

Stores customer information.

| Column | Data Type | Description |
|---|---|---|
| customer_id | SERIAL / INTEGER | Unique customer identifier |
| customer_name | VARCHAR | Customer name |
| customer_type | VARCHAR | Customer type such as Retailer or Corporate |

---

## suppliers

Stores supplier information.

| Column | Data Type | Description |
|---|---|---|
| supplier_id | SERIAL / INTEGER | Unique supplier identifier |
| supplier_name | VARCHAR | Supplier name |
| country | VARCHAR | Supplier country |

---

## purchase_invoices

Stores purchase invoice header information.

| Column | Data Type | Description |
|---|---|---|
| purchase_invoice_id | SERIAL / INTEGER | Unique purchase invoice identifier |
| supplier_id | INTEGER | Related supplier ID |
| invoice_date | DATE | Purchase invoice date |
| exchange_rate | NUMERIC | Exchange rate used to convert foreign currency purchases into local currency |

---

## purchase_items

Stores purchase invoice line items.

| Column | Data Type | Description |
|---|---|---|
| purchase_item_id | SERIAL / INTEGER | Unique purchase item identifier |
| purchase_invoice_id | INTEGER | Related purchase invoice ID |
| product_id | INTEGER | Purchased product ID |
| quantity | INTEGER | Purchased quantity |
| unit_price | NUMERIC | Purchase price per unit |

---

## sales_invoices

Stores sales invoice header information.

| Column | Data Type | Description |
|---|---|---|
| sales_invoice_id | SERIAL / INTEGER | Unique sales invoice identifier |
| customer_id | INTEGER | Related customer ID |
| invoice_date | DATE | Sales invoice date |

---

## sales_items

Stores sales invoice line items.

| Column | Data Type | Description |
|---|---|---|
| sales_item_id | SERIAL / INTEGER | Unique sales item identifier |
| sales_invoice_id | INTEGER | Related sales invoice ID |
| product_id | INTEGER | Sold product ID |
| quantity | INTEGER | Sold quantity |
| unit_price | NUMERIC | Sales price per unit |

---

## inventory_movements

Stores inventory changes caused by purchases and sales.

| Column | Data Type | Description |
|---|---|---|
| movement_id | SERIAL / INTEGER | Unique inventory movement identifier |
| product_id | INTEGER | Related product ID |
| movement_type | VARCHAR | Movement type: IN for stock increase, OUT for stock decrease |
| quantity | INTEGER | Movement quantity |
| movement_date | DATE | Inventory movement date |
| reference_type | VARCHAR | Source of movement such as PURCHASE or SALE |

---

## expenses

Stores operational expenses.

| Column | Data Type | Description |
|---|---|---|
| expense_id | SERIAL / INTEGER | Unique expense identifier |
| title | VARCHAR | Expense title |
| category | VARCHAR | Expense category such as Rent, Utilities, or Logistics |
| amount | NUMERIC | Expense amount |
| expense_date | DATE | Expense date |

---

## salary_payments

Stores employee salary payment records.

| Column | Data Type | Description |
|---|---|---|
| salary_payment_id | SERIAL / INTEGER | Unique salary payment identifier |
| employee_id | INTEGER | Related employee ID |
| amount | NUMERIC | Salary payment amount |
| payment_date | DATE | Salary payment date |

---

# Views

## vw_current_stock

Shows the current stock level for each product.

| Column | Description |
|---|---|
| product_id | Product ID |
| product_name | Product name |
| category | Product category |
| brand | Product brand |
| current_stock | Current available stock calculated from inventory movements |

Formula:

```text
Current Stock = Total IN Quantity - Total OUT Quantity
```

---

## vw_sales_revenue

Shows total sales revenue by sales invoice.

| Column | Description |
|---|---|
| sales_invoice_id | Sales invoice ID |
| invoice_date | Sales invoice date |
| customer_name | Customer name |
| total_sales_amount | Total revenue of the sales invoice |

Formula:

```text
Total Sales Amount = Quantity × Unit Price
```

---

## vw_purchase_cost

Shows total purchase cost by purchase invoice.

| Column | Description |
|---|---|
| purchase_invoice_id | Purchase invoice ID |
| invoice_date | Purchase invoice date |
| supplier_name | Supplier name |
| total_purchase_cost | Total purchase cost converted using exchange rate |

Formula:

```text
Total Purchase Cost = Quantity × Unit Price × Exchange Rate
```

---

## vw_simple_profit_loss

Shows a simple profit/loss summary.

| Column | Description |
|---|---|
| total_sales | Total sales revenue |
| total_purchases | Total purchase cost |
| total_expenses | Total operational expenses |
| total_salaries | Total salary payments |
| net_profit | Simple net profit or loss |

Formula:

```text
Net Profit = Total Sales - Total Purchases - Total Expenses - Total Salaries
```

---

# Notes

- All data used in this project is sample and anonymized.
- This project uses a simplified profit/loss calculation.
- A more accurate accounting model would calculate Cost of Goods Sold instead of subtracting total purchases.
- The project is designed for SQL practice, database design, and reporting portfolio demonstration.