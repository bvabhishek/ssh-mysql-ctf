CREATE DATABASE IF NOT EXISTS ctfdb;
USE ctfdb;

-- Create hashdump table
CREATE TABLE IF NOT EXISTS hashdump (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    hash VARCHAR(255) NOT NULL
);

-- Insert sample hash
INSERT INTO hashdump (username, hash)
VALUES ('admin', '87f65f44aeed2e785ad9a232c3c20e0b57cbf369');

-- Create restricted player user
CREATE USER 'ptcuser'@'%' IDENTIFIED BY 'playerpass';

-- Grant read-only access to hashdump
GRANT SELECT ON ctfdb.hashdump TO 'ptcuser'@'%';

FLUSH PRIVILEGES;
