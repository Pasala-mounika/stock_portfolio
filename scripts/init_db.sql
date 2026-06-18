-- Create database and dedicated user for the portfolio app
CREATE DATABASE IF NOT EXISTS portfolio_db;

-- Create a dedicated user (change 'change_me' to a secure password)
CREATE USER IF NOT EXISTS 'portfolio_user'@'localhost' IDENTIFIED BY 'change_me';

-- Grant privileges on the app database
GRANT ALL PRIVILEGES ON portfolio_db.* TO 'portfolio_user'@'localhost';
FLUSH PRIVILEGES;

-- Optionally: switch to the database and create tables (the app will create tables on startup)
USE portfolio_db;

-- End of script
