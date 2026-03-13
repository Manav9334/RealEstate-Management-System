# Real Estate Management System (MySQL)

## Overview
This project is a fully normalized relational database system designed to manage real estate operations including users, agents, properties, inquiries, and transactions.

## Features
- 5 normalized relational tables
- Foreign key constraints ensuring referential integrity
- 100+ sample records
- Advanced analytical SQL queries
- Stored procedures for business logic
- ER Diagram included

## Database Schema
Tables:
- Users
- Agents
- Properties
- Inquiries
- Transactions

## Advanced SQL Concepts Used
- JOIN operations
- GROUP BY & HAVING
- Aggregate functions
- Stored Procedures
- ENUM constraints
- Foreign Keys

## Sample Analytical Query
Total Sales by Agent:
```sql
SELECT a.name, COUNT(t.transaction_id), SUM(t.final_price)
FROM Agents a
JOIN Properties p ON a.agent_id = p.agent_id
JOIN Transactions t ON p.property_id = t.property_id
GROUP BY a.name;