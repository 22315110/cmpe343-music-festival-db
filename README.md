# Music Festival & Concert Management Database (CMPE 343)

**University:** Cyprus International University (CIU)  
**Course:** CMPE 343 - Database Management Systems and Programming I (Fall 2026-2027)  
**Instructors:** Prof. Dr. Melike Sah Direkoglu & Behnam Shahriari  
**Database Platform:** PostgreSQL (Supabase)

## 1. Project Overview

This repository contains our database design, DDL statements, DML sample data, ER diagram, relational model, and 15 SQL queries for a Music Festival & Concert Management system.

## 2. Project Structure

```text
cmpe343-music-festival-db/
├── docs/
│   └── ERD_AND_RELATIONAL_MODEL.md
├── sql/
│   ├── 01_schema_ddl.sql
│   ├── 02_seed_and_dml.sql
│   ├── 03_queries_part1.sql
│   └── 04_queries_part2.sql
├── .env.example
├── .gitignore
└── README.md
```

## 3. Database Tables

The database consists of 7 normalized tables:

1. `festivals` - Stores festival name, city, start/end dates, maximum capacity, and status.
2. `stages` - Stores stage details and capacity for each festival (`festival_id` FK).
3. `artists` - Stores artist/band information, music genre, country, and contact email.
4. `performances` - Connects `festivals`, `stages`, and `artists` with date, start/end time, performance fee, and headliner flag.
5. `attendees` - Stores registered participant information and birth date.
6. `tickets` - Connects `festivals` and `attendees` with ticket type (`VIP`, `REGULAR`, `STUDENT`, `EARLY BIRD`), price, purchase date, and payment status.
7. `sponsors` - Stores sponsorship agreements, tier (`Platinum`, `Gold`, `Silver`, `Bronze`), and funding amount per festival (`festival_id` FK).

For the full ER Diagram and Relational Model, see [docs/ERD_AND_RELATIONAL_MODEL.md](./docs/ERD_AND_RELATIONAL_MODEL.md).

## 4. SQL Queries Overview

- `sql/03_queries_part1.sql` (Queries 1-8): Aggregations (`COUNT`, `SUM`, `AVG`, `ROUND`), `GROUP BY`, `HAVING`, multi-table `INNER JOIN`, and string functions (`UPPER`, `LOWER`, `CONCAT`, `LEFT`, `LENGTH`).
- `sql/04_queries_part2.sql` (Queries 9-15): Date/time functions (`AGE`, `EXTRACT`, duration calculations), subqueries (`WHERE > AVG`, `IN`), `CASE WHEN`, `COALESCE`, `LEFT JOIN`, window functions (`RANK() OVER`), and CTEs (`WITH`).

## 5. Configuration Note

Database credentials and connection strings are not uploaded to GitHub. See `.env.example` for the environment variable structure.
