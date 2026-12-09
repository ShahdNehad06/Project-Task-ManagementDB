# Project and Task Management System

## Project Overview

A database system designed to manage clients, projects, tasks, employees, teams, team members, and work hours. The system uses SQL Server to organize data and maintain relationships between the database tables.

The project has two phases:

- **Phase 1:** Creating the database and the tables.
- **Phase 2:** Modifying data, retrieving data (SELECT, joins, aggregation), and views, on the same database.

## Database Tables

The database consists of the following seven tables:

1. `Clients`
2. `Employees`
3. `Teams`
4. `Team_Members`
5. `Projects`
6. `Tasks`
7. `Time_Logs`

## Database Relationships

- Clients 1:M Projects
- Teams 1:M Projects
- Projects 1:M Tasks
- Employees 1:M Tasks
- Tasks 1:M Time_Logs
- Employees 1:M Time_Logs
- Teams M:M Employees (through `Team_Members`)
- Teams 1:1 Employees (each team has one leader, and an employee can lead only one team)

## Project Structure

The project contains 3 SQL files in the     folder:

- `CreateDatabase.sql`: Database storage files configuration.
- `CreateTables.sql`: Creates the seven tables.
- `Phase2_Queries.sql`: The Phase 2 script (Parts 1 to 5).

The `design` folder contains the ERD and Mapping Diagram images.
The `screenshots` folder contains the screenshots of the Phase 2 query results.

### SQL Files Description

- **`CreateDatabase.sql`**: Creates the database storage files, including the primary data file (`.mdf`), secondary data files (`.ndf`), and two transaction log files (`.ldf`). It also configures `SIZE`, `MAXSIZE`, and `FILEGROWTH`.
- **`CreateTables.sql`**: Creates the seven database tables, including their columns, data types, primary keys, foreign keys, and named constraints. It also includes simple examples of the `ALTER`, `TRUNCATE`, and `DROP` commands at the end of the file.
- **`Phase2Queries.sql`**: The Phase 2 script, organized by Part (1 to 5). Every task has a number and the name of the responsible member. This is the file we submit.

### Design Files

The ERD and the Mapping Diagram were each designed twice: once by hand and once using draw.io.

- **`ERD`**: The Entity Relationship Diagram showing the entities and their relationships (hand-drawn version and draw.io version).
- **`Mapping_Diagram`**: The relational schema mapping showing the tables, columns, primary keys, and foreign keys (hand-drawn version and draw.io version).

## Team Members and Responsibilities

### 1. Shahd Nehad Mohamed (Team Leader)

- Phase 1: Create the `Teams` and `Time_Logs` tables. Integrate and test the DDL scripts.
- Phase 2: Tasks 4, 17, 19, 23.

### 2. Sara Mostafa Ismail Mohamed

- Phase 1: Create and configure the database storage files. Create the `Team_Members` junction table.
- Phase 2: Tasks 2, 18, 20, 25.

### 3. Omar Mohamed Salah Eldin Awad

- Phase 1: Create the `Tasks` table. Define its columns, primary key, foreign keys, and constraints.
- Phase 2: Tasks 3, 16, 21, 24.

### 4. Malak Tarek Ahmed Mohamed

- Phase 1: Create the `Employees` table. Define its columns, primary key, and constraints.
- Phase 2: Tasks 7, 10, 14.

### 5. Farah Gamal Mohamed Abdelrahman

- Phase 1: Create the `Clients` table. Define its columns, primary key, and constraints.
- Phase 2: Tasks 8, 11, 12.

### 6. Amr Khaled Mohamed Abdelghany

- Phase 1: Create the `Projects` table. Define its columns, primary key, foreign keys, and constraints.
- Phase 2: Tasks 5, 13, 22.

### 7. Abdullah Shady

- Phase 2: Tasks 1, 6, 9, 15.

### How to Run

1. Run `CreateDatabase.sql`.
2. Run `CreateTables.sql`.
3. Run `Phase2Queries.sql`

Always run on a fresh database. The ids used in the inserts (for example the client ids starting from 140) depend on the identity counters starting from the beginning, so running the inserts twice, or after a DELETE or TRUNCATE, will break the foreign keys.

## Team Rules

- Each member must work on their assigned tasks and coordinate with other members when necessary.
- All members must follow the agreed table names, column names, and data types.
- Every table must have an appropriate primary key.
- Foreign keys and named constraints must be defined consistently.
- Tables must be created in the correct dependency order.
- Write code only inside your own tasks in `Phase2Queries.sql`, to avoid conflicts when merging.
- Every query must be tested on a clean database before merging.
- Every member must understand the whole project, not only their own tasks.
