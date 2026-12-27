# SHAMS Coffee Beans Store

**Collaborative university project** · Database Design · PHP · MySQL

## Overview
A database-driven coffee store management system for products, customers, orders, payments, shipments, and basic store statistics.

## My contribution
**Database Designer & SQL Developer**
- Designed the Entity Relationship Diagram (ERD) and relational schema.
- Designed six related entities: Customers, Products, Orders, OrderItems, Payments, and Shipments.
- Applied normalization through 3NF.
- Prepared an SQL view (`OrderTotals`) and sixteen SQL queries in the original coursework.
- Worked with joins, aggregation, subqueries, data modification, and transaction examples.

## Technologies
MySQL 8, PHP 8, PDO, HTML, CSS, JavaScript, XAMPP

## Database highlights
- Primary and foreign key relationships.
- Unique constraints for payment and shipment order references.
- Order totals calculated from order items rather than stored as derived data.
- Transaction examples using ROLLBACK.

## Repository files
- `database/shamsstore_schema_reconstructed.sql` — reconstructed schema based on the project report.
- `database/illustrative_queries_reconstructed.sql` — illustrative SQL exercises based on the query topics documented in the report.

## Important reproducibility note
The original project ZIP and original SQL files were not present among the recovered files. The SQL files in this repository are explicitly labeled as reconstructed/illustrative and are not represented as the original submissions. The PHP application source code and ERD image have not yet been recovered.

## Project documentation
The project report documents the six-table schema, normalization to 3NF, the `OrderTotals` view, and sixteen SQL exercises. The original README describes local setup through XAMPP and phpMyAdmin.
