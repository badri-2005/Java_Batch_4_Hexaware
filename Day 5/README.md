# Day 5 - Databases, Normalisation and Data Definition – MySQL 8.4 LTS

| Field | Details |
|---|---|
| Date | 11/12/2026 |
| Set | 1 |
| Scenario | Retail Inventory Management |
| Business Scenario | A retailer keeps stock in a single spreadsheet (`SKU`, product name, category, supplier name, supplier phone, warehouse, quantity, reorder level). |

## Tasks

| # | Task |
|---:|---|
| 1 | Normalise the spreadsheet to 3NF, list the insert, update and delete anomalies in the original, and draw the ER diagram. |
| 2 | Write a MySQL script that creates the schema with InnoDB tables, primary keys, foreign keys, `UNIQUE`, `CHECK (quantity >= 0)`, `DEFAULT`, and referential actions (`ON DELETE RESTRICT / ON UPDATE CASCADE`). |
| 3 | Insert at least 10 rows per table and demonstrate four deliberately failing inserts: duplicate key, missing parent, negative quantity, and `NULL` in a mandatory column. |
| 4 | Use `UPDATE` and `DELETE` with `WHERE` to correct a supplier phone number and remove discontinued SKUs. Show the `SELECT` before and after. |
| 5 | Explore the system databases (`information_schema`, `mysql`, `performance_schema`, `sys`) and list the schema tables from `information_schema` with their engine and row count. |

## Deliverables

| Deliverable |
|---|
| `schema.sql` |
| `seed_data.sql` |
| ER diagram |
| Failing-insert evidence |
