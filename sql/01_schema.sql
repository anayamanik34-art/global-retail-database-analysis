CREATE SCHEMA IF NOT EXISTS retail;

CREATE TABLE IF NOT EXISTS retail.regions (
    region_id SMALLINT PRIMARY KEY,
    region_name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS retail.countries (
    country_code CHAR(2) PRIMARY KEY,
    country_name TEXT NOT NULL UNIQUE,
    region_id SMALLINT NOT NULL REFERENCES retail.regions(region_id)
);

CREATE TABLE IF NOT EXISTS retail.stores (
    store_id INTEGER PRIMARY KEY,
    store_name TEXT NOT NULL,
    country_code CHAR(2) NOT NULL REFERENCES retail.countries(country_code),
    opened_on DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS retail.customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    country_code CHAR(2) NOT NULL REFERENCES retail.countries(country_code),
    created_at DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS retail.products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL,
    list_price NUMERIC(10, 2) NOT NULL CHECK (list_price >= 0)
);

CREATE TABLE IF NOT EXISTS retail.orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES retail.customers(customer_id),
    store_id INTEGER NOT NULL REFERENCES retail.stores(store_id),
    ordered_at DATE NOT NULL,
    currency_code CHAR(3) NOT NULL,
    fx_to_usd NUMERIC(12, 6) NOT NULL CHECK (fx_to_usd > 0),
    order_status TEXT NOT NULL CHECK (order_status IN ('completed', 'cancelled', 'refunded'))
);

CREATE TABLE IF NOT EXISTS retail.order_items (
    order_id INTEGER NOT NULL REFERENCES retail.orders(order_id),
    product_id INTEGER NOT NULL REFERENCES retail.products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    discount_pct NUMERIC(5, 2) NOT NULL DEFAULT 0 CHECK (discount_pct BETWEEN 0 AND 100),
    PRIMARY KEY (order_id, product_id)
);

CREATE INDEX IF NOT EXISTS idx_orders_ordered_at ON retail.orders (ordered_at);
CREATE INDEX IF NOT EXISTS idx_orders_customer_date ON retail.orders (customer_id, ordered_at);
CREATE INDEX IF NOT EXISTS idx_order_items_product ON retail.order_items (product_id);