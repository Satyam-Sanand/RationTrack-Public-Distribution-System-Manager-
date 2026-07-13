-- ============================================================
-- RationTrack - Public Distribution System Manager
-- Database Schema
-- ============================================================

CREATE DATABASE IF NOT EXISTS rationtrack_db;
USE rationtrack_db;

-- -------------------------------------------------------
-- Admin / Users Table
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS admin_users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,  -- BCrypt hashed
    full_name   VARCHAR(100) NOT NULL,
    role        ENUM('ADMIN', 'OPERATOR') DEFAULT 'OPERATOR',
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Default admin: username=admin, password=admin123 (BCrypt hashed)
INSERT INTO admin_users (username, password, full_name, role)
VALUES ('admin',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh7y',
        'System Administrator', 'ADMIN')
ON DUPLICATE KEY UPDATE id=id;

-- -------------------------------------------------------
-- Beneficiaries Table
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS beneficiaries (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    ration_card_no  VARCHAR(20)  NOT NULL UNIQUE,
    head_name       VARCHAR(100) NOT NULL,
    address         TEXT         NOT NULL,
    ward_no         VARCHAR(20),
    category        ENUM('APL','BPL','AAY') NOT NULL DEFAULT 'APL',
    family_members  INT          NOT NULL DEFAULT 1,
    mobile          VARCHAR(15),
    aadhar_no       VARCHAR(16),
    is_active       BOOLEAN      DEFAULT TRUE,
    registered_on   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------
-- Grain/Commodity Stock Table
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS stock_inventory (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    commodity_name  VARCHAR(100) NOT NULL,
    unit            VARCHAR(20)  NOT NULL DEFAULT 'kg',
    quantity_kg     DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    threshold_kg    DECIMAL(10,2) NOT NULL DEFAULT 100.00,
    last_updated    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Seed default commodities
INSERT INTO stock_inventory (commodity_name, unit, quantity_kg, threshold_kg) VALUES
('Rice',      'kg', 5000.00, 500.00),
('Wheat',     'kg', 4000.00, 400.00),
('Sugar',     'kg', 1500.00, 150.00),
('Kerosene',  'litre', 800.00, 100.00),
('Dal',       'kg', 1200.00, 120.00)
ON DUPLICATE KEY UPDATE id=id;

-- -------------------------------------------------------
-- Stock Transactions (Inward / Outward)
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS stock_transactions (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    commodity_id    INT          NOT NULL,
    txn_type        ENUM('INWARD','OUTWARD') NOT NULL,
    quantity        DECIMAL(10,2) NOT NULL,
    remarks         VARCHAR(255),
    txn_date        TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    admin_id        INT,
    FOREIGN KEY (commodity_id) REFERENCES stock_inventory(id),
    FOREIGN KEY (admin_id)     REFERENCES admin_users(id)
);

-- -------------------------------------------------------
-- Monthly Distribution Records
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS distribution_records (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    beneficiary_id  INT          NOT NULL,
    commodity_id    INT          NOT NULL,
    month_year      VARCHAR(7)   NOT NULL,  -- Format: YYYY-MM
    quantity_given  DECIMAL(10,2) NOT NULL,
    distribution_date TIMESTAMP  DEFAULT CURRENT_TIMESTAMP,
    collected       BOOLEAN      DEFAULT FALSE,
    collected_on    TIMESTAMP    NULL,
    admin_id        INT,
    remarks         VARCHAR(255),
    UNIQUE KEY unique_dist (beneficiary_id, commodity_id, month_year),
    FOREIGN KEY (beneficiary_id) REFERENCES beneficiaries(id),
    FOREIGN KEY (commodity_id)   REFERENCES stock_inventory(id),
    FOREIGN KEY (admin_id)       REFERENCES admin_users(id)
);

-- -------------------------------------------------------
-- Distribution Entitlement Rules (per category per commodity)
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS entitlement_rules (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    category        ENUM('APL','BPL','AAY') NOT NULL,
    commodity_id    INT          NOT NULL,
    qty_per_member  DECIMAL(5,2) NOT NULL,  -- kg per family member per month
    UNIQUE KEY unique_rule (category, commodity_id),
    FOREIGN KEY (commodity_id) REFERENCES stock_inventory(id)
);

-- Default entitlement rules (kg per member per month)
INSERT INTO entitlement_rules (category, commodity_id, qty_per_member)
SELECT 'APL', id, CASE commodity_name
    WHEN 'Rice'     THEN 3.00
    WHEN 'Wheat'    THEN 2.00
    WHEN 'Sugar'    THEN 0.50
    WHEN 'Kerosene' THEN 0.50
    WHEN 'Dal'      THEN 0.50
    END
FROM stock_inventory WHERE commodity_name IN ('Rice','Wheat','Sugar','Kerosene','Dal')
ON DUPLICATE KEY UPDATE qty_per_member = VALUES(qty_per_member);

INSERT INTO entitlement_rules (category, commodity_id, qty_per_member)
SELECT 'BPL', id, CASE commodity_name
    WHEN 'Rice'     THEN 5.00
    WHEN 'Wheat'    THEN 4.00
    WHEN 'Sugar'    THEN 1.00
    WHEN 'Kerosene' THEN 1.00
    WHEN 'Dal'      THEN 1.00
    END
FROM stock_inventory WHERE commodity_name IN ('Rice','Wheat','Sugar','Kerosene','Dal')
ON DUPLICATE KEY UPDATE qty_per_member = VALUES(qty_per_member);

INSERT INTO entitlement_rules (category, commodity_id, qty_per_member)
SELECT 'AAY', id, CASE commodity_name
    WHEN 'Rice'     THEN 17.50
    WHEN 'Wheat'    THEN 17.50
    WHEN 'Sugar'    THEN 1.00
    WHEN 'Kerosene' THEN 2.00
    WHEN 'Dal'      THEN 1.50
    END
FROM stock_inventory WHERE commodity_name IN ('Rice','Wheat','Sugar','Kerosene','Dal')
ON DUPLICATE KEY UPDATE qty_per_member = VALUES(qty_per_member);
