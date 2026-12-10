# UAV Fleet Telemetry and Mission Management Database

## Project Overview

An academic Database Management Systems (DBMS) project based on MySQL 8.0, focusing on relational database architecture, simulated UAV fleet records, synthetic telemetry analysis, and database performance evaluation.

## Project Objectives

- Design an Enhanced Entity-Relationship (EER) model.
- Transform the conceptual model into a relational schema.
- Apply BCNF and 4NF normalization.
- Enforce data integrity through relational constraints.
- Explore stored procedures, triggers, and analytical views.
- Generate synthetic telemetry datasets.
- Evaluate indexing and partitioning performance.
- Demonstrate transaction management and ACID properties.

## Technologies

- MySQL 8.0
- SQL
- MySQL Workbench
- Draw.io
- Git & GitHub
- Visual Studio Code

## Database Concepts

- Strong and weak entities
- Primary and foreign keys
- Composite keys
- Recursive relationships
- Specialization
- Functional dependencies
- Database normalization
- Stored procedures
- Triggers and views
- Transactions
- B-tree indexing
- Range partitioning
- Recursive CTEs

## Repository Structure

| Directory | Description |
|---|---|
| `docs/` | Project documentation and diagrams |
| `sql/` | Database implementation scripts |
| `data/` | Seed and synthetic datasets |
| `tests/` | Database integrity tests |
| `benchmarks/` | Performance evaluation scripts |
| `results/` | Experimental results |

## Development Status

- [x] GitHub Repository
- [x] Development Environment Setup
- [x] Conceptual Design
- [x] Database Initialization
- [x] Relational Mapping & Table Creation
- [x] Normalization & Constraints
- [x] Synthetic Data Generation
- [ ] Stored Procedures
- [ ] Triggers & Audit Logs
- [ ] Views & Analytical Queries
- [ ] Transactions & ACID
- [ ] Indexing & Partitioning
- [ ] Testing & Benchmarking
- [ ] Final EER Diagram
- [ ] Final Report & Documentation

## Project Scope

This project is an academic database simulation using synthetic data. It does not connect to or control real aircraft.

## Academic Context

Course: Database Management Systems

Database Engine: MySQL 8.0

Status: Under Development

## Database Implementation Status

The current database implementation includes:

- 10 relational tables
- 25 columns
- 10 primary keys
- 5 foreign keys
- 12 CHECK constraints
- 2 UNIQUE constraints
- 29 total constraints

## Normalization and Integrity

- Normalization analysis up to BCNF and 4NF
  under the stated dependency assumptions.
- Primary and foreign key validation.
- CHECK and NOT NULL constraint validation.
- Specialization validation queries.

## Documentation

- [Relational Schema](docs/relational-schema.md)
- [Normalization Analysis](docs/normalization-analysis.md)

## Current Limitations

- Specialization rules are validated but not enforced.
- Audit records are currently inserted manually.
- Performance benchmarks have not been conducted.

## Synthetic Dataset Results

| Metric | Result |
|---|---:|
| Benchmark samples | 50000 |
| Total synthetic records | 50011 |
| Generation time | 5.42 seconds |
| Mean sample value | 49.91 |
| Standard deviation | 28.84 |
| Validation | PASSED |

All synthetic data generation and validation operations
are implemented entirely in SQL using MySQL 8.0.