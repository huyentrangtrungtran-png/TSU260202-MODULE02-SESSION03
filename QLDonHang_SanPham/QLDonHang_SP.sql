CREATE DATABASE ss03_tsu;
USE ss03_tsu;

-- 1. Tạo bảng Sản phẩm
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);
-- 2. Tạo bảng Đơn hàng
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    customer_name VARCHAR(150) NOT NULL
);

-- 3. Tạo bảng trung gian Chi tiết đơn hàng (order_items)
CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL DEFAULT 1,
    -- Xác định PRIMARY KEY kép (Composite Key)
    PRIMARY KEY (order_id, product_id),
    -- Xác định FOREIGN KEY tham chiếu đến hai bảng gốc
    CONSTRAINT fk_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);


