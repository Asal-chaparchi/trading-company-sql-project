-- =========================
-- EMPLOYEES
-- =========================
INSERT INTO employees (full_name, role, monthly_salary, hire_date) VALUES
('Ali Rezaei', 'Accountant', 45000000, '2024-01-10'),
('Sara Ahmadi', 'Warehouse Manager', 38000000, '2024-02-15'),
('Reza Karimi', 'Sales Expert', 42000000, '2024-03-01');

-- =========================
-- PRODUCTS
-- =========================
INSERT INTO products (product_name, category, brand, unit) VALUES
('DDR4 8GB RAM', 'RAM', 'Kingston', 'pcs'),
('DDR4 16GB RAM', 'RAM', 'Crucial', 'pcs'),
('256GB SSD', 'SSD', 'Samsung', 'pcs'),
('512GB SSD', 'SSD', 'Western Digital', 'pcs'),
('64GB Flash Drive', 'Flash', 'SanDisk', 'pcs');

-- =========================
-- CUSTOMERS
-- =========================
INSERT INTO customers (customer_name, customer_type) VALUES
('Tehran Tech Market', 'Retailer'),
('Pars Digital Store', 'Retailer'),
('Noor IT Company', 'Corporate');

-- =========================
-- SUPPLIERS
-- =========================
INSERT INTO suppliers (supplier_name, country) VALUES
('Shenzhen Tech Co', 'China'),
('Dubai Storage Trading', 'UAE');

-- =========================
-- PURCHASE INVOICES
-- =========================
INSERT INTO purchase_invoices (supplier_id, invoice_date, exchange_rate) VALUES
(1, '2025-01-05', 600000),
(2, '2025-01-12', 605000);

-- =========================
-- PURCHASE ITEMS
-- =========================
INSERT INTO purchase_items (purchase_invoice_id, product_id, quantity, unit_price) VALUES
(1, 1, 100, 8),
(1, 3, 80, 18),
(2, 2, 70, 16),
(2, 5, 200, 4);

-- =========================
-- SALES INVOICES
-- =========================
INSERT INTO sales_invoices (customer_id, invoice_date) VALUES
(1, '2025-01-20'),
(2, '2025-01-25'),
(3, '2025-02-15');

-- =========================
-- SALES ITEMS
-- =========================
INSERT INTO sales_items (sales_invoice_id, product_id, quantity, unit_price) VALUES
(1, 1, 40, 7800000),
(1, 3, 30, 16500000),
(2, 5, 100, 3800000),
(3, 2, 25, 14500000),
(3, 4, 20, 28500000);

-- =========================
-- INVENTORY MOVEMENTS
-- =========================
INSERT INTO inventory_movements (product_id, movement_type, quantity, movement_date, reference_type) VALUES
(1, 'IN', 100, '2025-01-05', 'PURCHASE'),
(3, 'IN', 80, '2025-01-05', 'PURCHASE'),
(2, 'IN', 70, '2025-01-12', 'PURCHASE'),
(5, 'IN', 200, '2025-01-12', 'PURCHASE'),
(1, 'OUT', 40, '2025-01-20', 'SALE'),
(3, 'OUT', 30, '2025-01-20', 'SALE'),
(5, 'OUT', 100, '2025-01-25', 'SALE'),
(2, 'OUT', 25, '2025-02-15', 'SALE'),
(4, 'OUT', 20, '2025-02-15', 'SALE');

-- =========================
-- EXPENSES
-- =========================
INSERT INTO expenses (title, category, amount, expense_date) VALUES
('Office Rent', 'Rent', 70000000, '2025-01-30'),
('Internet & Utilities', 'Utilities', 8000000, '2025-01-30'),
('Shipping Cost', 'Logistics', 25000000, '2025-02-10');

-- =========================
-- SALARY PAYMENTS
-- =========================
INSERT INTO salary_payments (employee_id, amount, payment_date) VALUES
(1, 45000000, '2025-01-31'),
(2, 38000000, '2025-01-31'),
(3, 42000000, '2025-01-31');