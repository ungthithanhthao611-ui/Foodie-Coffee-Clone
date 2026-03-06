-- Migration: Add payment_method and payment_status to orders table
-- Execute this script to add payment tracking to existing orders

ALTER TABLE orders 
ADD COLUMN payment_method VARCHAR(50) DEFAULT 'COD' COMMENT 'Payment method: COD or VNPAY',
ADD COLUMN payment_status VARCHAR(50) DEFAULT 'UNPAID' COMMENT 'Payment status: PAID or UNPAID';

-- Update existing orders to have default values
UPDATE orders 
SET payment_method = 'COD', 
    payment_status = 'UNPAID'
WHERE payment_method IS NULL;
