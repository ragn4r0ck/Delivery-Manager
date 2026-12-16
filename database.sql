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

INSERT INTO couriers (name, phone, vehicle_type, description) VALUES
('Youssef El Amrani', '0612345678', 'motorcycle', 'Livreur rapide dans le centre-ville.'),
('Salma Bennani', '0623456789', 'car', 'Spécialisée dans les colis volumineux.'),
('Omar Tazi', '0634567890', 'motorcycle', 'Disponible en soirée.'),
('Imane Idrissi', '0645678901', 'car', NULL),
('Hamza Alaoui', '0656789012', 'motorcycle', 'Couvre la zone industrielle.'),
('Nada Chraibi', '0667890123', 'car', 'Nouvelle recrue, aucune livraison effectuée.');

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES
('CMD-2026-001', 'Colis électronique', 850.00, 'delivered', '2026-08-05', 1),
('CMD-2026-002', 'Documents administratifs', 120.00, 'delivered', '2026-08-12', 2),
('CMD-2026-003', 'Vêtements et accessoires', 430.50, 'delivered', '2026-08-19', 3),
('CMD-2026-004', 'Produits alimentaires', 275.00, 'delivered', '2026-08-27', 4),
('CMD-2026-005', 'Matériel informatique', 1250.00, 'delivered', '2026-09-03', 1),
('CMD-2026-006', 'Livres et fournitures', 95.00, 'delivered', '2026-09-10', 3),
('CMD-2026-007', 'Électroménager', 1850.00, 'delivered', '2026-09-17', 2),
('CMD-2026-008', 'Pièces automobiles', 640.00, 'delivered', '2026-09-24', 4),
('CMD-2026-009', 'Colis divers', 310.00, 'delivered', '2026-09-29', 5),
('CMD-2026-010', 'Meubles de bureau', 980.00, 'delivered', '2026-10-02', 2),
('CMD-2026-011', 'Équipement sportif', 520.00, 'delivered', '2026-10-06', 1),
('CMD-2026-012', 'Produits cosmétiques', 380.00, 'delivered', '2026-10-13', 3),
('CMD-2026-013', 'Matériel informatique', 1490.00, 'delivered', '2026-10-18', 4),
('CMD-2026-014', 'Documents administratifs', 150.00, 'delivered', '2026-10-22', 5),
('CMD-2026-015', 'Produits alimentaires', 460.00, 'delivered', '2026-10-28', 1),
('CMD-2026-016', 'Smartphone', 2700.00, 'delivered', '2026-11-03', 1),
('CMD-2026-017', 'Pièces automobiles', 760.00, 'delivered', '2026-11-07', 2),
('CMD-2026-018', 'Vêtements et accessoires', 545.00, 'delivered', '2026-11-11', 3),
('CMD-2026-019', 'Matériel informatique', 1620.00, 'delivered', '2026-11-15', 4),
('CMD-2026-020', 'Colis divers', 240.00, 'delivered', '2026-11-19', 5),
('CMD-2026-021', 'Électroménager', 1350.00, 'delivered', '2026-11-23', 2),
('CMD-2026-022', 'Produits alimentaires', 325.00, 'delivered', '2026-11-27', 1),
('CMD-2026-023', 'Livres et fournitures', 180.00, 'delivered', '2026-12-01', 3),
('CMD-2026-024', 'Meubles de bureau', 1120.00, 'delivered', '2026-12-03', 4),
('CMD-2026-025', 'Équipement sportif', 690.00, 'delivered', '2026-12-05', 5),
('CMD-2026-026', 'Colis électronique', 890.00, 'delivered', '2026-12-08', 1),
('CMD-2026-027', 'Produits cosmétiques', 415.00, 'delivered', '2026-12-10', 2),
('CMD-2026-028', 'Ustensiles de cuisine', 350.00, 'delivered', '2026-12-12', 3),
('CMD-2026-029', 'Smartphone', 3150.00, 'pending', '2026-12-14', 1),
('CMD-2026-030', 'Matériel informatique', 1780.00, 'pending', '2026-12-15', 4),
('CMD-2026-031', 'Pièces automobiles', 620.00, 'pending', '2026-12-16', 2),
('CMD-2026-032', 'Colis divers', 210.00, 'pending', '2026-12-18', 5);
