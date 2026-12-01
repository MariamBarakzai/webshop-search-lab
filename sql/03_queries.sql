USE webshop_search;

-- exact name search
EXPLAIN SELECT * FROM produkt WHERE name = 'Laptop Pro 150000';

-- category and price range
EXPLAIN SELECT kategorie, preis FROM produkt
WHERE kategorie = 'Bildschirm' AND preis BETWEEN 100 AND 101;

-- name starts with
EXPLAIN SELECT * FROM produkt WHERE name LIKE 'Laptop Pro 15000%';

-- where the indexes do not help
EXPLAIN SELECT * FROM produkt WHERE name LIKE '%Pro 15000%';
EXPLAIN SELECT * FROM produkt WHERE preis BETWEEN 100 AND 101;

-- fails with error 1062 (duplicate entry for the unique index)
INSERT INTO produkt (name, kategorie, marke, preis, lagerstand)
VALUES ('Laptop Pro 150000', 'Computer', 'Acme', 1.00, 1);