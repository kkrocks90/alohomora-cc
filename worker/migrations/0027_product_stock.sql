-- 1 = in stock, 0 = out of stock (shown as sold out and blocked at checkout).
ALTER TABLE products ADD COLUMN in_stock INTEGER NOT NULL DEFAULT 1;
