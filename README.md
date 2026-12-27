# SQL-Project
# 🏥 Hospital Management System – SQL Data Analysis

## 📌 Project Overview
The Hospital Management System SQL project focuses on managing and analyzing hospital-related data using MySQL.

The project explores patient information, doctor details, appointments, treatments, and billing records. SQL queries are used to clean data, perform data quality checks, analyze hospital operations, and generate meaningful insights.

## 🎯 Project Objectives
- Create a structured hospital management database.
- Organize hospital data into relational tables.
- Perform data cleaning and standardization.
- Identify missing values and data quality issues.
- Analyze patient visits and appointment trends.
- Evaluate doctor workload and treatment costs.
- Examine billing and payment patterns.
- Generate insights to support hospital operational decisions.

## 🗄️ Database Structure

The project consists of five main tables:

| Table | Description |
|---|---|
| Patients | Stores patient details, contact information, registration, and insurance data |
| Doctors | Contains doctor details, specialization, experience, and hospital branch |
| Appointments | Stores patient appointments, dates, times, visit reasons, and status |
| Treatments | Contains treatment types, descriptions, costs, and treatment dates |
| Billing | Stores billing amounts, payment methods, dates, and payment status |

## 🛠️ Tools & Technologies
- MySQL
- SQL
- Relational Database Management
- Data Cleaning
- Data Analysis

## 🧹 Data Cleaning & Quality Checks

The project includes several data cleaning and validation techniques:

- Removing extra spaces using `TRIM()`
- Standardizing names using `UPPER()`, `LOWER()`, and `CONCAT()`
- Creating full name columns
- Standardizing email addresses
- Cleaning gender and appointment status values
- Standardizing billing payment methods and statuses
- Checking duplicate patient and doctor IDs
- Identifying missing patient and appointment information
- Checking invalid treatment costs and billing amounts
- Identifying appointment records without matching patients

## 📊 SQL Analysis

The project uses SQL queries to analyze hospital operations, including:

- Total number of patients, doctors, and appointments
- Patient gender distribution
- Appointment status analysis
- Doctors by specialization
- Doctor appointment workload
- Total and average treatment costs
- Treatment type analysis
- Total hospital billing
- Billing by payment method
- Payment status analysis
- Patient appointment details using JOIN
- Patient treatment and billing details using multiple JOINs
- Top 5 doctors by appointment count
- Top 10 patients by total billing
- Monthly appointment trends
- Treatments costing more than average
- Treatment cost categorization using CASE
- Patients with multiple appointments
- Pending appointments
- Unpaid and pending bills
- Treatment cost versus billing amount comparison
- Appointment completion percentage

## 📈 Key Business Insights

The analysis helps identify:

- The largest patient gender group
- Appointment completion, pending, and cancellation patterns
- Doctors handling the highest number of appointments
- Medical specializations with the highest doctor availability
- Treatment categories with higher average costs
- Total hospital billing generated
- Most frequently used payment methods
- Paid versus unpaid billing amounts
- Monthly appointment demand
- Patients with frequent hospital visits

## 💡 Business Recommendations

- Improve appointment reminders and scheduling.
- Balance doctor workloads across departments.
- Follow up on unpaid and pending bills.
- Review treatment costs and billing patterns.
- Allocate hospital resources according to monthly appointment demand.
- Maintain accurate and consistent hospital records.

## 📂 Project Files

- `Hospital Management.sql` – SQL script containing database creation, table structures, data cleaning, quality checks, and analytical queries.

## 🚀 Skills Demonstrated

- SQL Database Creation
- Data Cleaning and Standardization
- Data Quality Checking
- Aggregate Functions
- GROUP BY and ORDER BY
- JOINs and Multiple JOINs
- Subqueries
- CASE Statements
- Date Functions
- Business Data Analysis
- Data-Driven Decision Making

## 👨‍💻 Author

**Muhammad Aadhil**

BCA Graduate | Aspiring Data Analyst

GitHub: [aadhiadhil](https://github.com/aadhiadhil)
