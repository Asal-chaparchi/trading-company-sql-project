-- =========================
-- EMPLOYEES
-- =========================
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL,
    monthly_salary NUMERIC(14,2) NOT NULL,
    hire_date DATE NOT NULL
);

-- =========================
-- PRODUCTS
-- =========================
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    brand VARCHAR(50),
    unit VARCHAR(20) DEFAULT 'pcs'
);

-- =========================
-- CUSTOMERS
-- =========================
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_type VARCHAR(50)
);

-- =========================
-- SUPPLIERS
-- =========================
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

-- =========================
-- PURCHASE INVOICES
-- =========================
CREATE TABLE purchase_invoices (
    purchase_invoice_id SERIAL PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id),
    invoice_date DATE NOT NULL,
    exchange_rate NUMERIC(14,2) DEFAULT 1
);

-- =========================
-- PURCHASE ITEMS
-- =========================
CREATE TABLE purchase_items (
    purchase_item_id SERIAL PRIMARY KEY,
    purchase_invoice_id INT REFERENCES purchase_invoices(purchase_invoice_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL
);

-- =========================
-- SALES INVOICES
-- =========================
CREATE TABLE sales_invoices (
    sales_invoice_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    invoice_date DATE NOT NULL
);

-- =========================
-- SALES ITEMS
-- =========================
CREATE TABLE sales_items (
    sales_item_id SERIAL PRIMARY KEY,
    sales_invoice_id INT REFERENCES sales_invoices(sales_invoice_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL
);

-- =========================
-- INVENTORY MOVEMENTS
-- =========================
CREATE TABLE inventory_movements (
    movement_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    movement_type VARCHAR(10) CHECK (movement_type IN ('IN','OUT')),
    quantity INT NOT NULL,
    movement_date DATE NOT NULL,
    reference_type VARCHAR(50)
);

-- =========================
-- EXPENSES
-- =========================
CREATE TABLE expenses (
    expense_id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    category VARCHAR(50),
    amount NUMERIC(14,2),
    expense_date DATE
);

-- =========================
-- SALARY PAYMENTS
-- =========================
CREATE TABLE salary_payments (
    salary_payment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    amount NUMERIC(14,2),
    payment_date DATE
);