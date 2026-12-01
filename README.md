# Webshop Search Lab

A small MariaDB project that shows how indexes speed up searches. A product table with 300,000 rows is searched without and with indexes, and `EXPLAIN` shows how MariaDB runs each query.

## Results

| Query | Without index | With index |
|---|---|---|
| `name = 'Laptop Pro 150000'` | 0.146 s, full table scan (`ALL`), about 298,700 rows | 0.003 s, `const`, 1 row |
| `kategorie = 'Bildschirm' AND preis BETWEEN 100 AND 101` | 0.089 s, `ALL`, about 298,700 rows | 0.003 s, `range`, 51 rows, `Using index` |
| `name LIKE 'Laptop Pro 15000%'` | 0.126 s, `ALL`, about 298,700 rows | 0.003 s, `range`, 2 rows |

The times were measured on a local XAMPP installation and will differ on other machines.

## Where an index does not help

| Query | Result | Why |
|---|---|---|
| `name LIKE '%Pro 15000%'` | `ALL` | The wildcard is at the start, so the sort order of the index is useless. |
| `preis BETWEEN 100 AND 101` | `ALL` | The composite index starts with `kategorie`, and the query does not use it. |

## Indexes

| Index | Columns | Type |
|---|---|---|
| `PRIMARY` | `produkt_id` | primary key |
| `uq_produkt_name` | `name` | unique, also rejects duplicate names (error 1062) |
| `idx_kat_preis` | `kategorie`, `preis` | composite |

## What it demonstrates

- A full table scan reads every row, an index jumps directly to the matching rows.
- A composite index only helps if the query uses its first column.
- `LIKE 'abc%'` can use an index, `LIKE '%abc'` cannot.
- `EXPLAIN` columns: `type` (`ALL`, `const`, `ref`, `range`), `key`, `rows`.
- Indexes have costs: more storage and slower INSERT, UPDATE and DELETE.

## Setup

1. Start MariaDB (for example with XAMPP).
2. Create the database with 300,000 products (no indexes yet):
   ```
   mysql -u root -p < sql/01_setup.sql
   ```
3. Run the queries in `sql/03_queries.sql` in the `mysql` client and note the times.
4. Create the indexes with `sql/02_indexes.sql` and run the queries again.

Running `01_setup.sql` again resets everything to the state without indexes.

## Author

Mariam Barakzai, student of computer science (HTL).