INSERT OR IGNORE INTO categories (category_id, category_name) VALUES
    (1, 'Electronics'),
    (2, 'Accessories'),
    (3, 'Home & Office');

INSERT OR IGNORE INTO products (product_id, product_name, category_id, price) VALUES
    (1, 'Wireless Mouse', 2, 599.00),
    (2, 'Mechanical Keyboard', 1, 2499.00),
    (3, 'Desk Lamp', 3, 1199.00),
    (4, 'USB-C Hub', 2, 1499.00);

INSERT OR IGNORE INTO orders (order_id, order_date, customer_name) VALUES
    (1, '2026-10-05', 'Aarav'),
    (2, '2026-10-18', 'Diya'),
    (3, '2026-11-02', 'Rohan'),
    (4, '2026-11-21', 'Ananya');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 2, 599.00),
    (1, 2, 1, 2499.00),
    (2, 3, 2, 1199.00),
    (3, 2, 1, 2499.00),
    (3, 4, 2, 1499.00),
    (4, 1, 1, 599.00);