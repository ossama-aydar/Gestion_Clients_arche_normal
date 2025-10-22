-- SQL to create the clients table
CREATE DATABASE IF NOT EXISTS gestion_clients;
USE gestion_clients;

CREATE TABLE IF NOT EXISTS clients (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prenom VARCHAR(100) NOT NULL,
  age INT NOT NULL
);

INSERT INTO clients (nom, prenom, age) VALUES
('El Amrani', 'Youssef', 25),
('Ait Lahcen', 'Fatima', 30),
('Benali', 'Omar', 22),
('Bouziane', 'Khadija', 28),
('Tazi', 'Hamza', 35),
('El Idrissi', 'Sara', 24),
('Ouazzani', 'Mohamed', 40),
('Essafi', 'Amina', 27),
('Chakiri', 'Rachid', 33),
('Aydar', 'Osama', 18);
