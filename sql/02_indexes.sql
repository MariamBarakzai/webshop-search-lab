USE webshop_search;

CREATE UNIQUE INDEX uq_produkt_name ON produkt (name);
CREATE INDEX idx_kat_preis ON produkt (kategorie, preis);

SHOW INDEX FROM produkt;