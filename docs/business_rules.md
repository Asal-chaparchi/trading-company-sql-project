# Business Rules

This document describes the main business rules used in the Trading Company Accounting & Inventory SQL Project.

## General Rules

- The company imports and sells computer hardware products such as RAM, SSDs, flash drives, and storage devices.
- All data used in this project is sample and anonymized.
- The system tracks purchases, sales, inventory movements, expenses, salaries, and simple profit/loss.
- The project is designed as a SQL-based database and reporting system, not a full ERP application.

## Product Rules

- Each product has a category, brand, and unit.
- Product categories may include RAM, SSD, Flash, and other computer hardware items.
- Products can be purchased from suppliers and sold to customers.
- Each product can appear in multiple purchase invoices and multiple sales invoices.

## Supplier Rules

- Each supplier represents a company or business that provides products to the trading company.
- Each purchase invoice belongs to one supplier.
- A supplier can have multiple purchase invoices.

## Customer Rules

- Each customer represents a business or organization that buys products from the company.
- Each sales invoice belongs to one customer.
- A customer can have multiple sales invoices.

## Purchase Rules

- Each purchase invoice belongs to one supplier.
- Each purchase invoice can contain multiple purchase items.
- Each purchase item is related to one product.
- Purchase items include product, quantity, and unit price.
- Purchase costs are calculated using quantity, unit price, and exchange rate.
- Purchase invoices use exchange rates because imported goods may be purchased in foreign currency.

Purchase cost formula:

```text
Purchase Cost = Quantity × Unit Price × Exchange Rate
```

## Sales Rules

- Each sales invoice belongs to one customer.
- Each sales invoice can contain multiple sales items.
- Each sales item is related to one product.
- Sales revenue is calculated using quantity and unit price.
- Sales decrease inventory through OUT inventory movements.

Sales revenue formula:

```text
Sales Revenue = Quantity × Unit Price
```

## Inventory Rules

- Inventory increases are recorded as IN movements.
- Inventory decreases are recorded as OUT movements.
- Purchases usually create IN inventory movements.
- Sales usually create OUT inventory movements.
- Current stock is calculated from inventory movements.

Current stock formula:

```text
Current Stock = Total IN Quantity - Total OUT Quantity
```

## Expense Rules

- Operational expenses are stored in the expenses table.
- Expenses may include rent, utilities, logistics, marketing, office costs, and other business costs.
- Expenses reduce company profit.

## Salary Rules

- Employee salary payments are stored in the salary_payments table.
- Salary payments are stored separately from operational expenses.
- Salary payments reduce company profit.

## Profit and Loss Rule

Simple net profit is calculated as:

```text
Net Profit = Total Sales - Total Purchases - Total Expenses - Total Salaries
```

If net profit is positive, the company made a profit.

If net profit is negative, the company had a loss.

## Accounting Note

This project uses a simplified profit/loss calculation.

In a more accurate accounting model, profit should be calculated using Cost of Goods Sold instead of total purchases.

More accurate formula:

```text
Net Profit = Total Sales - Cost of Goods Sold - Expenses - Salaries
```

Cost of Goods Sold is not implemented in the first version of this project.

## Data Privacy Rule

- All published data must be sample and anonymized.
- No private company data should be committed to GitHub.
- The project is based on a trading company scenario and does not expose real business records.