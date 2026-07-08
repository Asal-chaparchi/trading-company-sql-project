-- =========================
-- VIEW: Current Stock
-- =========================

CREATE VIEW vw_current_stock AS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.brand,
    COALESCE(SUM(
        CASE
            WHEN im.movement_type = 'IN' THEN im.quantity
            WHEN im.movement_type = 'OUT' THEN -im.quantity
            ELSE 0
        END
    ), 0) AS current_stock
FROM products p
LEFT JOIN inventory_movements im
    ON p.product_id = im.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category,
    p.brand;

-- =========================
-- VIEW: Sales Revenue By Invoice
-- =========================

CREATE VIEW vw_sales_revenue AS
SELECT
    si.sales_invoice_id,
    si.invoice_date,
    c.customer_name,
    SUM(si_item.quantity * si_item.unit_price) AS total_sales_amount
FROM sales_invoices si
JOIN customers c
    ON si.customer_id = c.customer_id
JOIN sales_items si_item
    ON si.sales_invoice_id = si_item.sales_invoice_id
GROUP BY
    si.sales_invoice_id,
    si.invoice_date,
    c.customer_name;

-- =========================
-- VIEW: Purchase Cost By Invoice
-- =========================

CREATE VIEW vw_purchase_cost AS
SELECT
    pi.purchase_invoice_id,
    pi.invoice_date,
    s.supplier_name,
    SUM(pi_item.quantity * pi_item.unit_price * pi.exchange_rate) AS total_purchase_cost
FROM purchase_invoices pi
JOIN suppliers s
    ON pi.supplier_id = s.supplier_id
JOIN purchase_items pi_item
    ON pi.purchase_invoice_id = pi_item.purchase_invoice_id
GROUP BY
    pi.purchase_invoice_id,
    pi.invoice_date,
    s.supplier_name;

-- =========================
-- VIEW: Simple Profit And Loss
-- =========================

CREATE VIEW vw_simple_profit_loss AS
WITH sales AS (
    SELECT COALESCE(SUM(quantity * unit_price), 0) AS total_sales
    FROM sales_items
),
purchases AS (
    SELECT COALESCE(SUM(pi_item.quantity * pi_item.unit_price * pi.exchange_rate), 0) AS total_purchases
    FROM purchase_items pi_item
    JOIN purchase_invoices pi
        ON pi_item.purchase_invoice_id = pi.purchase_invoice_id
),
expenses_total AS (
    SELECT COALESCE(SUM(amount), 0) AS total_expenses
    FROM expenses
),
salaries AS (
    SELECT COALESCE(SUM(amount), 0) AS total_salaries
    FROM salary_payments
)
SELECT
    sales.total_sales,
    purchases.total_purchases,
    expenses_total.total_expenses,
    salaries.total_salaries,
    sales.total_sales
        - purchases.total_purchases
        - expenses_total.total_expenses
        - salaries.total_salaries AS net_profit
FROM sales
CROSS JOIN purchases
CROSS JOIN expenses_total
CROSS JOIN salaries;

