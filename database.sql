DROP DATABASE IF EXISTS delivery_service;
CREATE DATABASE delivery_service
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE delivery_service;

CREATE TABLE couriers (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE deliveries (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    status ENUM('pending', 'delivered') NOT NULL DEFAULT 'pending',
    delivery_date DATE NOT NULL,
    courier_id INT UNSIGNED NOT NULL,
    CONSTRAINT chk_deliveries_amount CHECK (amount > 0),
    CONSTRAINT fk_deliveries_courier
        FOREIGN KEY (courier_id) REFERENCES couriers (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;
