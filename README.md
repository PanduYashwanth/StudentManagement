# Student Management System - SQL

A beginner-friendly Student Management System built using **MySQL and SQL**.

## Project Overview

This project demonstrates how SQL can be used to create and manage student data in a relational database.

The project includes database creation, table creation, data insertion, filtering, sorting, pattern matching, aggregate functions, grouping, and basic data analysis.

## Technologies Used

- MySQL
- SQL
- MySQL Workbench

## Database

**Database Name:** `student_management`

**Table Name:** `students`

### Table Structure

| Column | Data Type | Description |
|---|---|---|
| student_id | INT | Unique student ID |
| name | VARCHAR(50) | Student name |
| age | INT | Student age |
| gender | VARCHAR(10) | Student gender |
| city | VARCHAR(50) | Student city |
| department | VARCHAR(20) | Student department |
| marks | INT | Student marks |
| email | VARCHAR(100) | Student email |

## SQL Concepts Covered

- CREATE DATABASE
- USE
- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- AND / OR
- BETWEEN
- LIKE
- ORDER BY
- LIMIT
- DISTINCT
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()
- GROUP BY
- HAVING

## Sample Queries

### Display all students

```sql
SELECT * FROM students;
