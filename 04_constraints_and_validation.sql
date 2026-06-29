-- ==========================================
-- Stage 4: Database Constraints & Data Integrity
-- ==========================================
-- In this stage, we learn how to restrict the data stored in a 
-- database using Constraints (rules that prevent invalid data).
--
-- Key Constraints introduced:
--   - SERIAL PRIMARY KEY: Auto-incrementing unique identifier
--   - NOT NULL: Prevents NULL values in key fields
--   - UNIQUE: Ensures all values in a column are distinct
--   - CHECK: Enforces conditional checks (e.g., price > 0)
--   - DEFAULT: Set fallback values if no value is provided

-- 1. Create a 'products' table with constraints
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    sku_code CHAR(8) UNIQUE NOT NULL,
    price NUMERIC(10,2) CHECK (price > 0),
    stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),
    is_available BOOLEAN DEFAULT TRUE,
    category TEXT NOT NULL,
    added_on DATE DEFAULT CURRENT_DATE,
    last_update TIMESTAMP DEFAULT NOW()
);

-- 2. Populate the products table with sample data
-- Note how the 'product_id' and 'added_on' fields are automatically filled.
INSERT INTO products (name, sku_code, price, stock_quantity, is_available, category)
VALUES
    ('Wireless Mouse', 'WM123456', 699.99, 50, TRUE, 'Electronics'),
    ('Bluetooth Speaker', 'BS234567', 1499.00, 30, TRUE, 'Electronics'),
    ('Laptop Stand', 'LS345678', 799.50, 20, TRUE, 'Accessories'),
    ('USB-C Hub', 'UC456789', 1299.99, 15, TRUE, 'Accessories'),
    ('Notebook', 'NB567890', 99.99, 100, TRUE, 'Stationery'),
    ('Pen Set', 'PS678901', 199.00, 200, TRUE, 'Stationery'),
    ('Coffee Mug', 'CM789012', 299.00, 75, TRUE, 'Home & Kitchen'),
    ('LED Desk Lamp', 'DL890123', 899.00, 40, TRUE, 'Home & Kitchen'),
    ('Yoga Mat', 'YM901234', 499.00, 25, TRUE, 'Fitness'),
    ('Water Bottle', 'WB012345', 349.00, 60, TRUE, 'Fitness');

-- 3. Verify all records are inserted and constraints are applied
SELECT * FROM products;
