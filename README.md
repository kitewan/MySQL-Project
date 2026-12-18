# Ride-Sharing Management System

## Project Overview

The **Ride-Sharing Management System** is a relational database project developed using MySQL. The purpose of this project is to manage and organise the main operations of a ride-sharing service, including passengers, drivers, vehicles, routes, trips, payments, and ratings.

The database is designed to demonstrate practical knowledge of relational database management, SQL queries, table relationships, data integrity, stored procedures, and triggers.

## Project Objectives

The main objectives of this project are to:

- Design and implement a relational database for a ride-sharing service.
- Store and manage passenger and driver information.
- Organise vehicle, vehicle category, and route information.
- Record and manage trips and their statuses.
- Store payment details and customer ratings.
- Apply database constraints to maintain data integrity.
- Use SQL queries to retrieve and analyse information.
- Automate selected operations using stored procedures and triggers.

## Technologies Used

- **MySQL** – Relational database management system.
- **MySQL Workbench** – Database development and administration environment.
- **SQL** – Database creation, data manipulation, and querying.

## Database Structure

The database is named `ride_sharing` and contains nine tables.

| Table | Description |
|---|---|
| `Users` | Stores passenger information. |
| `Drivers` | Stores driver details and availability status. |
| `Vehicle_types` | Contains vehicle categories and fare information. |
| `Vehicles` | Stores vehicle information and driver assignments. |
| `Routes` | Stores pickup locations, drop-off locations, and distances. |
| `Trips` | Manages trip information, assignments, and trip statuses. |
| `Payments` | Stores payment amounts, methods, and payment statuses. |
| `Ratings` | Stores customer ratings and comments. |
| `Trip_log` | Records new trip activity and timestamps. |

## Main Features

### 1. Database Management
- Creation of the `ride_sharing` database.
- Creation of nine related tables.
- Definition of primary keys and foreign keys.
- Use of UNIQUE, CHECK, NOT NULL, DEFAULT, and ENUM constraints.

### 2. Data Management
- Insertion of sample passengers, drivers, vehicles, routes, and trips.
- Updating driver availability and trip information.
- Retrieving records using SELECT statements.
- Filtering and sorting information using WHERE and ORDER BY.

### 3. SQL Queries and Data Analysis
The project demonstrates several SQL operations:

- SELECT, WHERE, AND, LIKE, BETWEEN, and IN.
- ORDER BY and DISTINCT.
- Aggregate functions such as COUNT, SUM, AVG, MIN, and MAX.
- GROUP BY and HAVING.
- String and date functions.
- CASE and IF statements.

### 4. JOIN Operations
Different JOIN operations are used to combine information from related tables:

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

These queries allow information from passengers, drivers, routes, trips, and payments to be displayed together.

### 5. Stored Procedures

Two stored procedures are implemented:

**GetUserTrips**

Retrieves the trips associated with a specific user, including route information and trip status.

**CalculateFare**

Calculates the fare for a trip using the vehicle category's base fare, the route distance, and the price per kilometre.

Fare calculation formula:

`Total Fare = Base Fare + (Distance × Price per km)`

### 6. Triggers

The project includes two database triggers:

**log_trip_insert**

Automatically inserts a record into the `Trip_log` table whenever a new trip is created.

**free_driver_after_trip**

Updates the driver's availability to `available` when an assigned trip changes to the `completed` status.

## Installation and Setup

### Requirements

- MySQL Server
- MySQL Workbench

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR-USERNAME/Ride-Sharing-Management-System.git
```

### Step 2: Open the SQL File

Open MySQL Workbench and load the project SQL script:

`ride_sharing.sql`

### Step 3: Execute the Script

Run the SQL script to:

1. Create the database.
2. Create all nine tables.
3. Define primary and foreign keys.
4. Insert sample data.
5. Execute SQL queries.
6. Create stored procedures and triggers.

### Step 4: Explore the Database

After execution, select the `ride_sharing` database in MySQL Workbench and explore the tables, relationships, and query results.

## Sample Data

The project includes sample data to demonstrate database functionality.

| Data | Number of Records |
|---|---:|
| Users | 6 |
| Drivers | 4 |
| Vehicle types | 3 |
| Vehicles | 3 |
| Routes | 8 |
| Trips | 8 |
| Payments | 6 |
| Ratings | 6 |

The sample dataset includes different trip statuses, payment methods, vehicle categories, and customer ratings.

The total recorded payment amount in the original sample dataset is **€91.65**.

## Screenshots

Screenshots of the database implementation and query results can be added here.

Suggested screenshots:

- Database and table structure.
- Entity Relationship Diagram (ERD).
- Sample data in the tables.
- JOIN query results.
- Aggregate query results.
- Stored procedures.
- Trigger implementation and test results.

## Future Improvements

Possible improvements for future versions include:

- User authentication and access control.
- Real-time driver location tracking.
- Automatic driver assignment.
- Integration with online payment services.
- Improved cancellation and refund management.
- Advanced reports and data visualisation.
- A graphical user interface for passengers and drivers.
- Expanded testing and stronger database validation.

## Learning Outcomes

Through this project, I gained practical experience in:

- Relational database design.
- Creating and managing MySQL databases.
- Establishing relationships using primary and foreign keys.
- Applying SQL constraints.
- Writing queries using different SQL commands.
- Combining tables using JOIN operations.
- Using aggregate functions for data analysis.
- Developing stored procedures and triggers.
- Testing and maintaining database functionality.

## Author

**Ride-Sharing Management System**

Developed as a MySQL database project to demonstrate relational database design and SQL programming skills.
