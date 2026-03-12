# library-management-database
# Library Management Database (MySQL)

A MySQL database project modeling a library management system, including users, books/works, authors, genres, loans, reservations, fines, ratings, and administrative logs.

This project was built as an academic database design assignment and is organized here as a portfolio artifact.

## Features (What the database supports)
- User management (users, admin users)
- Catalog management (works/books, authors, genres)
- Many-to-many relationships:
  - Works ↔ Authors
  - Works ↔ Genres
- Library operations:
  - Loans (tracking status and dates)
  - Reservations
  - Fines (with status)
  - Ratings/reviews
- Audit logging:
  - Admin actions on users
  - Admin actions on works

## Tech Stack
- SQL (MySQL)

## Repository Contents
- `sql/Projeto_BD_Final.sql`  
  Contains:
  - schema (CREATE TABLE + constraints)
  - sample data inserts
  - example queries and database operations (ALTER/INDEX/UPDATE)

## How to Run (MySQL Workbench)
1. Open MySQL Workbench (or another MySQL client).
2. Create a new SQL tab.
3. Open and run: `sql/Projeto_BD_Final.sql`

> Tip: If you prefer a clean reset, ensure the script starts with:
> `DROP DATABASE IF EXISTS Biblioteca1;`
> before creating the database.

## Example Queries
The script includes example queries demonstrating:
- JOINs between core entities (loans, users, works, authors, genres)
- Filtering, ordering, and aggregation
- Subqueries (e.g., comparisons against averages)
- Indexing for performance

## Notes / Improvements
Future improvements may include:
- splitting the script into `schema.sql`, `seed.sql`, and `queries.sql`
- adding an ER diagram (ERD) under `/assets`
- refining constraints and ON DELETE/ON UPDATE behaviors

---
If you'd like to use this project or suggest improvements, feel free to open an issue.
