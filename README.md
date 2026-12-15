# 🎸 Music Festival & Concert Management — Relational Database System (`CMPE 343`)

**University:** Cyprus International University (CIU)  
**Course:** `CMPE 343` — Database Management Systems and Programming I (Fall 2026–2027)  
**Instructors:** Prof. Dr. Melike Şah Direkoğlu & Behnam Shahriari  
**Database Engine:** PostgreSQL (Hosted on **Supabase Cloud**)

---

## 📌 1. Project Overview
This repository contains the complete database design, Data Definition Language (DDL) schema, Data Manipulation Language (DML) seed dataset, Entity-Relationship Diagram (ERD), Relational Model, and 15 analytical/statistical management queries for a multi-stage **Music Festival & Concert Management System**.

---

## 🗂️ 2. Repository Structure

```text
cmpe343-sql-project/
├── docs/
│   ├── ERD_AND_RELATIONAL_MODEL.md   # Mermaid Crow's Foot ERD & Relational Schema Notation
│   └── PROJECT_REPORT_DRAFT.md       # Academic English Project Report (Ready for Word/PDF export)
├── sql/
│   ├── 01_schema_ddl.sql             # 7 Tables with PK, FK, UNIQUE, CHECK, and DEFAULT constraints
│   ├── 02_seed_and_dml.sql           # 62 fictional records (INSERT) + UPDATE and DELETE operations
│   └── 03_analytical_queries.sql     # 15 statistical & management SQL queries
├── .env.example                      # Safe template for database connection environment variables
├── .gitignore                        # Prevents committing real passwords or .env files
└── README.md                         # Project documentation
```

---

## 🏗️ 3. Database Schema (7 Normalized Tables)

1. **`festivals`**: Core festival metadata, dates, city, maximum capacity, and status.
2. **`stages`**: Stages belonging to each festival ($1:N$ with `festivals`).
3. **`artists`**: Solo artists and bands performing across festivals.
4. **`performances`**: Junction table ($M:N$) linking `festivals`, `stages`, and `artists` with date, time slots, fees, and headliner flags.
5. **`attendees`**: Registered concertgoers and demographic details (`birth_date`).
6. **`tickets`**: Junction table ($M:N$) linking `festivals` and `attendees` with tiered pricing (`VIP`, `REGULAR`, `STUDENT`, `EARLY BIRD`) and payment status.
7. **`sponsors`**: Corporate sponsorship contracts per festival ($1:N$ with `festivals`).

👉 See [docs/ERD_AND_RELATIONAL_MODEL.md](./docs/ERD_AND_RELATIONAL_MODEL.md) for the full visual Entity-Relationship Diagram and Relational Model.

---

## 📊 4. Summary of the 15 Analytical SQL Queries (`sql/03_analytical_queries.sql`)

| # | Analytical Focus | Key SQL Concepts Used |
| :-: | :--- | :--- |
| **Q1** | Ticket Sales & Revenue Breakdown by Tier | `GROUP BY`, `COUNT`, `SUM`, `ORDER BY` |
| **Q2** | Sponsorship Revenue & Avg Contribution by Tier | `GROUP BY`, `SUM`, `AVG`, `ROUND` (Numeric) |
| **Q3** | Festival Ticket Revenue & Avg Ticket Price | `INNER JOIN`, `GROUP BY`, `COUNT`, `SUM`, `AVG`, `ROUND` |
| **Q4** | Artist Concert Count & Total Fee Earnings | `INNER JOIN`, `GROUP BY`, `COUNT`, `SUM` |
| **Q5** | High-Budget Festivals Audit (>$75,000 Artist Cost) | `INNER JOIN`, `GROUP BY`, `HAVING` |
| **Q6** | Master Operations Schedule Across 4 Tables | `3x INNER JOIN`, Multi-column `ORDER BY` |
| **Q7** | Attendee Badge Directory Formatting | `String Functions` (`UPPER`, `CONCAT`, `LOWER`, `LENGTH`) |
| **Q8** | Promotional Artist & Stage Lineup Banners | `String Functions` (`CONCAT`, `UPPER`, `LEFT`) + `JOIN` |
| **Q9** | Attendee Age & Demographic Breakdown | `Date Functions` (`AGE`, `EXTRACT`, `CURRENT_DATE`) |
| **Q10** | Festival Days & Average Concert Slot Duration (Mins) | `Date/Time Math`, `EXTRACT(EPOCH)`, `ROUND` |
| **Q11** | Above-Average Paid Performances | `Scalar Subquery` (`WHERE fee > (SELECT AVG...)`) |
| **Q12** | VIP Ticket Holders Contact Directory | `IN Subquery` |
| **Q13** | Customer Spending Tier Segmentation | `Advanced SQL`: `CASE WHEN`, `COALESCE`, `LEFT JOIN` |
| **Q14** | Artist Fee Ranking Within Each Festival | `Advanced SQL`: `Window Function` (`RANK() OVER`) |
| **Q15** | Executive Financial P&L Report (Net Profit per Festival) | `Advanced SQL`: `WITH CTE`, `COALESCE`, `LEFT JOIN` |

---

## 🔒 5. Security & Environment Variables
No database passwords, connection strings, or API keys are committed to this repository. Copy `.env.example` to `.env` locally when connecting via external clients.
