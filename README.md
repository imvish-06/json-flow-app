JSON to MySQL Automated Database Structuring System
Project Overview
This project implements an automated system to convert complex hierarchical JSON data
into a structured relational database in MySQL. The system reads SQL schema and data f
iles and executes them through a custom-built C program using the MySQL C API. The go
al is to transform nested JSON structures into normalized relational tables, enabling efficie
nt CRUD operations and structured querying.
Objectives
- Convert hierarchical JSON data into relational MySQL tables
- Automatically create database schema using SQL scripts
- Insert structured data into relational tables
- Enable efficient CRUD operations on structured data
- Maintain data integrity using foreign key relationships
- Automate schema and data insertion using a C program
Technologies Used
Programming Language:
- C
- MySQL C API
Database:
- MySQL Server 8.0
Tools and Environment:
- Windows Command Prompt / Visual Studio Developer Command Prompt
- GCC Compiler (MinGW) or Microsoft Visual Studio Compiler
- MySQL Server and MySQL Client
- Modern browsers (Chrome, Edge, Firefox)
- MySQL Workbench or phpMyAdmin
System Architecture
Schema Layer (schema.sql)
Defines database structure, table creation, and foreign key relationships.
Data Layer (sample_data.sql)
Contains INSERT statements that populate relational tables.
Execution Layer (sql_to_mysql.c)
C program that connects to MySQL, reads SQL files, executes statements, and handles tr
ansactions.
Implementation Workflow
Step 1: Create Database
mysql -u jsonuser -p
CREATE DATABASE jsondb;
USE jsondb;
Step 2: Compile the C Program
gcc sql_to_mysql.c -o sql_to_mysql
Step 3: Execute Schema File
sql_to_mysql.exe schema.sql
Step 4: Insert Data
sql_to_mysql.exe sample_data.sql
Database Structure
JSON Object → Database Table
JSON Field → Table Column
JSON Value → Column Value
Example:
pfmt_job table contains pfmt_job_id and job_name from JSON.
Features
- Automated schema creation
- Automated data insertion
- Supports nested JSON
- Transaction-safe execution
- Foreign key integrity
- Error handling
CRUD Operations
Create:
INSERT INTO pfmt_job (job_name) VALUES ('new_job');
Read:
SELECT * FROM pfmt_job;
Update:
UPDATE pfmt_job SET job_name='updated_job' WHERE pfmt_job_id=68;
Delete:
DELETE FROM pfmt_job WHERE pfmt_job_id=68;
Supported Environment
Operating Systems:
- Windows
- Linux
- macOS
Database:
- MySQL Server 8.0
- MariaDB
Compiler:
- GCC
- Visual Studio Compiler
Browser Support:
- Chrome
- Edge
- Firefox
Use Cases
- Media processing systems
- Streaming pipeline systems
- Workflow automation
- Configuration management
Advantages
- Fully automated database structuring
- Supports complex JSON
- Maintains relational integrity
- Scalable and efficient
Conclusion
This system converts hierarchical JSON data into a normalized relational MySQL databas
e using an automated C-based execution system, enabling structured storage, querying, a
nd CRUD operations.
