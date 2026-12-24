/*
====================================================================
                    SQL FOR DATA ENGINEERING
====================================================================

TOPIC    : ALTER TABLE
CATEGORY : DDL (Data Definition Language)
DATABASE : MySQL 8.0+
LEVEL    : Beginner to Intermediate
AUTHOR   : Deepan Saravanan

====================================================================
OVERVIEW
====================================================================

ALTER TABLE is a DDL command used to modify the structure
of an existing database table.

In Data Engineering, ALTER TABLE is commonly used to:

1. Add new columns.
2. Modify existing column data types.
3. Rename columns.
4. Rename tables.
5. Delete unwanted columns.
6. Add or remove constraints.
7. Support database schema evolution.

====================================================================
TOPICS COVERED
====================================================================

01. Create Sample Table
02. ADD COLUMN
03. ADD Multiple Columns
04. MODIFY COLUMN
05. RENAME COLUMN
06. CHANGE COLUMN
07. DROP COLUMN
08. RENAME TABLE
09. ADD Constraints
10. DROP Constraints
11. Data Engineering Applications
12. Interview Questions

====================================================================
*/


-- ================================================================
-- 01. CREATE SAMPLE TABLE
-- ================================================================

/*
PURPOSE:

Create a sample table to practice ALTER TABLE.

CREATE TABLE was already explained in Day 1.
*/

CREATE DATABASE IF NOT EXISTS de_project;

USE de_project;

CREATE TABLE employees_alter (
    employee_id INT,
    employee_name VARCHAR(100),
    salary DECIMAL(10,2)
);


-- Verify table structure.

DESCRIBE employees_alter;


-- ================================================================
-- 02. ADD COLUMN
-- ================================================================

/*
DEFINITION:

ADD COLUMN adds a new column to an existing table.

SYNTAX:

ALTER TABLE table_name
ADD COLUMN column_name datatype;

DATA ENGINEERING USE CASE:

Adding new fields when incoming source data changes.
*/

ALTER TABLE employees_alter
ADD COLUMN department VARCHAR(100);


DESCRIBE employees_alter;


-- ================================================================
-- 03. ADD MULTIPLE COLUMNS
-- ================================================================

/*
DEFINITION:

Multiple columns can be added using one ALTER TABLE command.
*/

ALTER TABLE employees_alter
ADD COLUMN hire_date DATE,
ADD COLUMN email VARCHAR(150);


DESCRIBE employees_alter;


-- ================================================================
-- 04. MODIFY COLUMN
-- ================================================================

/*
DEFINITION:

MODIFY changes the data type or attributes of an existing column.

IMPORTANT:

Existing data must be compatible with the new definition.
*/

ALTER TABLE employees_alter
MODIFY COLUMN employee_name VARCHAR(150);


DESCRIBE employees_alter;


-- ================================================================
-- 05. RENAME COLUMN
-- ================================================================

/*
DEFINITION:

RENAME COLUMN changes the name of an existing column.

Supported in MySQL 8.0+.
*/

ALTER TABLE employees_alter
RENAME COLUMN employee_name TO full_name;


DESCRIBE employees_alter;


-- ================================================================
-- 06. CHANGE COLUMN
-- ================================================================

/*
DEFINITION:

CHANGE COLUMN can rename a column and redefine its data type.

SYNTAX:

ALTER TABLE table_name
CHANGE COLUMN old_name new_name datatype;
*/

ALTER TABLE employees_alter
CHANGE COLUMN full_name employee_full_name VARCHAR(200);


DESCRIBE employees_alter;


-- ================================================================
-- 07. DROP COLUMN
-- ================================================================

/*
DEFINITION:

DROP COLUMN permanently removes a column and its stored data.

WARNING:

Always check dependencies before dropping columns.
*/

ALTER TABLE employees_alter
DROP COLUMN email;


DESCRIBE employees_alter;


-- ================================================================
-- 08. RENAME TABLE
-- ================================================================

/*
DEFINITION:

RENAME TO changes the name of an existing table.
*/

ALTER TABLE employees_alter
RENAME TO employee_details;


DESCRIBE employee_details;


-- ================================================================
-- 09. ADD CONSTRAINTS
-- ================================================================

/*
DEFINITION:

Constraints enforce rules to maintain data integrity.

PRIMARY KEY:

Uniquely identifies each record.
*/

ALTER TABLE employee_details
ADD CONSTRAINT pk_employee_details
PRIMARY KEY (employee_id);


/*
CHECK CONSTRAINT:

Ensures salary values satisfy a condition.
*/

ALTER TABLE employee_details
ADD CONSTRAINT chk_employee_salary
CHECK (salary >= 0);


-- ================================================================
-- 10. DROP CONSTRAINTS
-- ================================================================

/*
DEFINITION:

DROP CONSTRAINT operations remove existing constraints.

MySQL uses different syntax for different constraint types.
*/


-- Remove CHECK constraint.

ALTER TABLE employee_details
DROP CHECK chk_employee_salary;


-- Remove PRIMARY KEY.

ALTER TABLE employee_details
DROP PRIMARY KEY;


-- ================================================================
-- 11. DATA ENGINEERING APPLICATIONS
-- ================================================================

/*
SCENARIO:

A company receives employee data from an external system.

Initially, the source contains:

employee_id
employee_full_name
salary

Later, the source introduces a new column:

data_source

Instead of recreating the table, a Data Engineer can
modify its structure using ALTER TABLE.
*/


