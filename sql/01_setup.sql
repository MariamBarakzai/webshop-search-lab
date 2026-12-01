DROP DATABASE IF EXISTS webshop_search;
CREATE DATABASE webshop_search DEFAULT CHARACTER SET utf8mb4;
USE webshop_search;

CREATE TABLE produkt (
  produkt_id INT AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(100) NOT NULL,
  kategorie  VARCHAR(50)  NOT NULL,
  marke      VARCHAR(50)  NOT NULL,
  preis      DECIMAL(8,2) NOT NULL,
  lagerstand INT          NOT NULL
) ENGINE=InnoDB;

INSERT INTO produkt (name, kategorie, marke, preis, lagerstand)
SELECT
  CONCAT(ELT(1 + seq MOD 8, 'Laptop', 'Maus', 'Tastatur', 'Monitor',
             'Headset', 'SSD', 'Webcam', 'Dockingstation'), ' ',
         ELT(1 + seq MOD 5, 'Pro', 'Basic', 'Max', 'Mini', 'Plus'), ' ', seq),
  ELT(1 + seq MOD 6, 'Computer', 'Zubehoer', 'Bildschirm', 'Audio',
      'Speicher', 'Netzwerk'),
  ELT(1 + seq MOD 7, 'Acme', 'Nordtech', 'Bytecraft', 'Lumio',
      'Vertex', 'Orbit', 'Pixelwerk'),
  ROUND(5 + ((seq * 37) MOD 99500) / 100, 2),
  seq MOD 200
FROM seq_1_to_300000;