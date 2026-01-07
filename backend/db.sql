 

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    image VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    image VARCHAR(255),
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total_price DECIMAL(10, 2) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Insert sample data
INSERT INTO categories (name, image) VALUES 
('Electronics', 'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=500&q=80'),
('Fashion', 'https://images.unsplash.com/photo-1445205170230-053b83016050?w=500&q=80'),
('Home', 'https://images.unsplash.com/photo-1484101403033-57105d2b77ac?w=500&q=80'),
('Books', 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?w=500&q=80'),
('Sports', 'https://images.unsplash.com/photo-1461896704190-3213c9ad84bc?w=500&q=80');

INSERT INTO products (category_id, name, description, price, image) VALUES 
(1, 'Premium Wireless Headphones', 'Noise-cancelling over-ear headphones with 30-hour battery life.', 299.99, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800&q=80'),
(1, 'Smart Watch Series X', 'Fitness tracking, heart rate monitor, and built-in GPS.', 199.50, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&q=80'),
(1, 'Ultra 4K Monitor', '32-inch curved display for professional creative work.', 549.00, 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=800&q=80'),
(2, 'Designer Cotton Hoodie', 'Soft, high-quality organic cotton hoodie for maximum comfort.', 85.00, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=800&q=80'),
(2, 'Leather Sneakers', 'Classic minimalist sneakers made from premium Italian leather.', 120.00, 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&q=80'),
(3, 'Modern Ceramic Vase', 'Hand-crafted ceramic vase for minimal home decor.', 45.99, 'https://images.unsplash.com/photo-1581783898377-1c85bf937427?w=800&q=80'),
(3, 'Velvet Throw Pillow', 'Luxurious velvet pillow to add a touch of elegance to your sofa.', 25.00, 'https://images.unsplash.com/photo-1584100936595-c0654b55a2e2?w=800&q=80'),
(4, 'The Creative Mind', 'An insightful book about the psychology of creativity and innovation.', 18.95, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=800&q=80'),
(5, 'Pro Yoga Mat', 'Extra thick, non-slip mat for a comfortable workout session.', 55.00, 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=800&q=80');
