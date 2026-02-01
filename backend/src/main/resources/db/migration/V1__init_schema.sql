CREATE TABLE users (
    id UUID PRIMARY KEY,
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100),
    role VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shops (
    id UUID PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    address TEXT,
    lat DOUBLE PRECISION,
    lng DOUBLE PRECISION,
    owner_id UUID REFERENCES users(id),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id UUID PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    unit VARCHAR(20)
);

CREATE TABLE shop_products (
    id UUID PRIMARY KEY,
    shop_id UUID REFERENCES shops(id),
    product_id UUID REFERENCES products(id),
    price NUMERIC(10,2),
    stock INT,
    is_available BOOLEAN DEFAULT true
);

CREATE TABLE orders (
    id UUID PRIMARY KEY,
    shop_id UUID REFERENCES shops(id),
    customer_id UUID REFERENCES users(id),
    status VARCHAR(30),
    payment_type VARCHAR(20),
    total_amount NUMERIC(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(id),
    shop_product_id UUID REFERENCES shop_products(id),
    quantity INT,
    price NUMERIC(10,2)
);

CREATE INDEX idx_shop_products_product_id ON shop_products(product_id);
CREATE INDEX idx_shop_products_shop_id ON shop_products(shop_id);
CREATE INDEX idx_orders_shop_id ON orders(shop_id);

