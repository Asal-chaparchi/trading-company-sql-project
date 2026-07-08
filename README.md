# Trading Company Accounting & Inventory SQL Project

This project is a SQL-based database and reporting system designed for a trading company that imports and sells computer hardware products such as RAM, SSDs, flash drives, and storage devices.

The goal of this project is to model real-world accounting, inventory, purchase, sales, expense, salary, and warehouse workflows using a relational database structure.

## Project Goals

- Design a normalized relational database for a trading company
- Track purchases, sales, expenses, salaries, and inventory movements
- Calculate simple profit and loss
- Generate SQL reports for business analysis
- Create reusable SQL views for common reports

## Tech Stack

- PostgreSQL
- pgAdmin
- SQL
- Git / GitHub

## Database Tables

The project includes the following main tables:

- employees
- products
- customers
- suppliers
- purchase_invoices
- purchase_items
- sales_invoices
- sales_items
- inventory_movements
- expenses
- salary_payments

## ERD

The following diagram shows the database structure and relationships between tables.

![Database ERD](diagrams/erd.png)

## SQL Files

| File | Description |
|---|---|
| `01_create_tables.sql` | Creates the database tables |
| `02_insert_data.sql` | Inserts sample business data |
| `03_reports.sql` | Contains analytical SQL reports |
| `04_views.sql` | Creates reusable SQL views |

## Main Reports

The project includes reports for:

- Current stock
- Sales by product
- Sales revenue by invoice
- Purchase cost by invoice
- Total expenses
- Salary payments
- Simple profit and loss

## Views

The project includes the following views:

- `vw_current_stock`
- `vw_sales_revenue`
- `vw_purchase_cost`
- `vw_simple_profit_loss`

## Example Query

```sql
SELECT * FROM vw_simple_profit_loss;
```