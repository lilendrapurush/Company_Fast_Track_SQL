# DBMS SQL Fast Track: Company Database

## Purpose
Three guided 90-minute sessions take students from relational design to company sales reporting. Materials use MySQL 8.0+ and four relations: `department`, `employee`, `customer`, and `sale`. The same small business scenario is used throughout.

## The four relations
| Relation | Stores | Relationships |
| --- | --- | --- |
| `department` | Company departments, locations, budgets | One department has many employees |
| `employee` | Company staff and salary | Belongs to a department; may report to another employee |
| `customer` | Customer contact and credit information | One customer may have many sales |
| `sale` | Dated product sales, quantity, and price | Each sale belongs to one customer and one salesperson |

Primary keys are integer IDs. Department name and email are candidate keys. The schema includes `NOT NULL`, `UNIQUE`, `CHECK`, foreign keys, `RESTRICT`, and `SET NULL` behavior. Each sale stores a product name and price snapshot so the core stays at four relations.

## Before class
1. Confirm MySQL 8.0+ access.
2. Run `00_setup.sql` once. It creates/resets only `company_db`.
3. Run `01_session.sql`, `02_session.sql`, and `03_session.sql` in order, pausing at examples and practice prompts.

## Session plan
### Session 1 — Tables and data (90 minutes)
| Time | Activity |
| --- | --- |
| 0–10 | Introduce the company and identify entities, attributes, and relationships; sketch the four-table ER model. |
| 10–30 | Create/inspect tables; trace primary keys, foreign keys, and the manager self-reference. |
| 30–45 | Practice SELECT, aliases, calculated values, WHERE, BETWEEN, DISTINCT, and ORDER BY. |
| 45–65 | Insert a department, employee, customer, and sale; update a customer; delete in child-to-parent order. |
| 65–78 | Observe UNIQUE, CHECK, and foreign-key constraint failures. |
| 78–90 | Discuss keys, one-to-many relations, and why sales are separate records. |

### Session 2 — Company queries (90 minutes)
| Time | Activity |
| --- | --- |
| 0–10 | Retrieve and sort employees or sales. |
| 10–32 | Build multi-table inner join; compare LEFT and RIGHT joins; discuss CROSS JOIN result size. |
| 32–50 | Use COUNT, AVG, SUM, GROUP BY, and HAVING for headcount, units, and revenue. |
| 50–68 | Compare IN, NOT IN, EXISTS, NOT EXISTS, and joins; mention NULL behavior with NOT IN. |
| 68–78 | Join employees to managers using the self-reference. |
| 78–90 | Use UNION and discuss MySQL-compatible intersection/difference queries; attempt practice prompts. |

### Session 3 — Reusable reporting and review (90 minutes)
| Time | Activity |
| --- | --- |
| 0–12 | Retrieval warm-up: write a multi-table join from memory. |
| 12–30 | Create/query a sales detail view and inspect its definition. |
| 30–45 | Demonstrate ALTER TABLE add, rename, and drop column. |
| 45–58 | Trace RESTRICT and SET NULL; discuss preserving transaction history. |
| 58–78 | Build the monthly department performance report in pairs. |
| 78–90 | Compare DELETE, TRUNCATE, and DROP; exit ticket: write a join, aggregate, and constraint in plain language. |

## Coverage of last year's scripts
| Topic | Location |
| --- | --- |
| Database/table creation, keys, unique/check/not-null constraints | `00_setup.sql`; Session 1 |
| INSERT, UPDATE, DELETE, TRUNCATE, DROP, ALTER, inspect table definition | Sessions 1 and 3 (destructive examples commented) |
| SELECT, aliases, calculations, filtering, DISTINCT, ordering | Sessions 1 and 2 |
| Aggregate functions, GROUP BY, HAVING | Session 2 |
| Inner/outer/cross joins and self join | Session 2 |
| IN, NOT IN, EXISTS, NOT EXISTS | Session 2 |
| UNION, intersection and difference concepts | Session 2 |
| Views and referential actions | Session 3 |

## Dialect notes
- MySQL 8.0 does not support `INTERSECT` or `EXCEPT`; the session demonstrates equivalent query patterns.
- The earlier labs mixed inconsistent IDs and referenced missing columns. These scripts use one database and consistent seed data.
- Use a reset/disposable database before trying destructive examples. Run `00_setup.sql` to restore the sample data.
