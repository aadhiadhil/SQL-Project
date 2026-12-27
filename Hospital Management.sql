CREATE DATABASE Hospital_Management;
USE Hospital_Management;

#Create All 5 Tables Before Importing Data

CREATE TABLE Patients (
    patient_id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    contact_number VARCHAR(20),
    address VARCHAR(100),
    registration_date DATE,
    insurance_provider VARCHAR(50),
    insurance_number VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE Doctors (
    doctor_id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    specialization VARCHAR(50),
    phone_number VARCHAR(20),
    years_experience INT,
    hospital_branch VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE Appointments (
    appointment_id VARCHAR(10) PRIMARY KEY,
    patient_id VARCHAR(10),
    doctor_id VARCHAR(10),
    appointment_date DATE,
    appointment_time TIME,
    reason_for_visit VARCHAR(100),
    status VARCHAR(30)
);

CREATE TABLE Treatments (
    treatment_id VARCHAR(10) PRIMARY KEY,
    appointment_id VARCHAR(10),
    treatment_type VARCHAR(50),
    description VARCHAR(100),
    cost DECIMAL(10,2),
    treatment_date DATE
);

CREATE TABLE Billing (
    bill_id VARCHAR(10) PRIMARY KEY,
    patient_id VARCHAR(10),
    treatment_id VARCHAR(10),
    bill_date DATE,
    amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(30)
);

select*from patients;

DESCRIBE Patients;

DESCRIBE Doctors;

DESCRIBE Appointments;

DESCRIBE Treatments;

DESCRIBE Billing;

##Data Cleaning

#Remove extra spaces from names

UPDATE Patients
SET first_name = TRIM(first_name),
    last_name = TRIM(last_name);

UPDATE Doctors
SET first_name = TRIM(first_name),
    last_name = TRIM(last_name);

set sql_safe_updates=0;

#Standardize names to proper case

UPDATE Patients
SET first_name = CONCAT(
    UPPER(LEFT(first_name, 1)),
    LOWER(SUBSTRING(first_name, 2))
),
last_name = CONCAT(
    UPPER(LEFT(last_name, 1)),
    LOWER(SUBSTRING(last_name, 2))
);

UPDATE Doctors
SET first_name = CONCAT(
    UPPER(LEFT(first_name, 1)),
    LOWER(SUBSTRING(first_name, 2))
),
last_name = CONCAT(
    UPPER(LEFT(last_name, 1)),
    LOWER(SUBSTRING(last_name, 2))
);

#Add the missing columns

ALTER TABLE Patients
ADD COLUMN full_name VARCHAR(100);

ALTER TABLE Doctors
ADD COLUMN full_name VARCHAR(100);

#Populate full_name

UPDATE Patients
SET full_name = CONCAT(first_name, ' ', last_name);

UPDATE Doctors
SET full_name = CONCAT(first_name, ' ', last_name);

#Standardize email addresses

UPDATE Patients
SET email = LOWER(TRIM(email));

UPDATE Doctors
SET email = LOWER(TRIM(email));

#Standardize gender

UPDATE Patients
SET gender = UPPER(TRIM(gender));

#Clean appointment status

UPDATE Appointments
SET status = UPPER(TRIM(status));

#Clean billing fields

UPDATE Billing
SET payment_method = UPPER(TRIM(payment_method)),
    payment_status = UPPER(TRIM(payment_status));
    
#Verify the cleaned data

SELECT * FROM Patients LIMIT 10;
SELECT * FROM Doctors LIMIT 10;
SELECT DISTINCT gender FROM Patients;
SELECT DISTINCT status FROM Appointments;
SELECT DISTINCT payment_status FROM Billing;

#Data Quality Checking

#Check duplicate patient IDs

SELECT patient_id, COUNT(*)
FROM Patients
GROUP BY patient_id
HAVING COUNT(*) > 1;

#Check duplicate doctor IDs

SELECT doctor_id, COUNT(*)
FROM Doctors
GROUP BY doctor_id
HAVING COUNT(*) > 1;

#Check missing patient information

SELECT *
FROM Patients
WHERE first_name IS NULL
   OR last_name IS NULL
   OR email IS NULL
   OR date_of_birth IS NULL;
   
#Check missing appointment information

SELECT *
FROM Appointments
WHERE patient_id IS NULL
   OR doctor_id IS NULL
   OR appointment_date IS NULL
   OR status IS NULL;
   
   #Check missing treatment costs
   
   SELECT *
FROM Treatments
WHERE cost IS NULL
   OR cost <= 0;
   
   #Check missing billing amounts
   
 SELECT *
FROM Billing
WHERE amount IS NULL
   OR amount <= 0;
   
#Check appointment records without matching patients

SELECT a.*
FROM Appointments a
LEFT JOIN Patients p
ON a.patient_id = p.patient_id
WHERE p.patient_id IS NULL;

##Hospital Management SQL Analysis

#Total number of patients
SELECT COUNT(*) AS Total_Patients
FROM Patients;

#Total number of doctors
SELECT COUNT(*) AS Total_Doctors
FROM Doctors;

#Total appointments
SELECT COUNT(*) AS Total_Appointments
FROM Appointments;

#Appointment status analysis
SELECT status, COUNT(*) AS Total
FROM Appointments
GROUP BY status;

#Patient gender distribution
SELECT gender, COUNT(*) AS Total_Patients
FROM Patients
GROUP BY gender;

#Doctors by specialization
SELECT specialization, COUNT(*) AS Total_Doctors
FROM Doctors
GROUP BY specialization
ORDER BY Total_Doctors DESC;

#Doctor appointment workload
SELECT d.full_name,
       d.specialization,
       COUNT(a.appointment_id) AS Total_Appointments
FROM Doctors d
LEFT JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.full_name, d.specialization
ORDER BY Total_Appointments DESC;

#Total treatment cost
SELECT SUM(cost) AS Total_Treatment_Cost
FROM Treatments;

#Average treatment cost
SELECT ROUND(AVG(cost), 2) AS Average_Treatment_Cost
FROM Treatments;

#Treatment type analysis
SELECT treatment_type,
       COUNT(*) AS Total_Treatments,
       ROUND(AVG(cost), 2) AS Average_Cost
FROM Treatments
GROUP BY treatment_type
ORDER BY Total_Treatments DESC;

#Total hospital billing
SELECT SUM(amount) AS Total_Billing
FROM Billing;

#Billing by payment method
SELECT payment_method,
       COUNT(*) AS Total_Bills,
       SUM(amount) AS Total_Amount
FROM Billing
GROUP BY payment_method
ORDER BY Total_Amount DESC;

#Billing payment status
SELECT payment_status,
       COUNT(*) AS Total_Bills,
       SUM(amount) AS Total_Amount
FROM Billing
GROUP BY payment_status;

#Patient appointment details (JOIN)
SELECT p.full_name,
       a.appointment_date,
       a.appointment_time,
       a.reason_for_visit,
       a.status
FROM Patients p
JOIN Appointments a
ON p.patient_id = a.patient_id
ORDER BY a.appointment_date;

#Patient treatment and billing details (multiple JOINs)
SELECT p.full_name,
       t.treatment_type,
       t.cost,
       b.amount,
       b.payment_method,
       b.payment_status
FROM Patients p
JOIN Billing b
ON p.patient_id = b.patient_id
JOIN Treatments t
ON b.treatment_id = t.treatment_id;

#Find doctors with the highest appointment count
SELECT d.full_name,
       d.specialization,
       COUNT(a.appointment_id) AS Total_Appointments
FROM Doctors d
JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.full_name, d.specialization
ORDER BY Total_Appointments DESC
LIMIT 5;

#Find patients with the highest total billing
SELECT p.full_name,
       SUM(b.amount) AS Total_Billing
FROM Patients p
JOIN Billing b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.full_name
ORDER BY Total_Billing DESC
LIMIT 10;

#Monthly appointment trends
SELECT YEAR(appointment_date) AS Year,
       MONTH(appointment_date) AS Month,
       COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY YEAR(appointment_date), MONTH(appointment_date)
ORDER BY Year, Month;

#Treatments costing more than average
SELECT treatment_id,
       treatment_type,
       cost
FROM Treatments
WHERE cost > (
    SELECT AVG(cost)
    FROM Treatments
)
ORDER BY cost DESC;

#Categorize treatment costs using CASE
SELECT treatment_type,
       cost,
       CASE
           WHEN cost >= 10000 THEN 'High Cost'
           WHEN cost >= 5000 THEN 'Medium Cost'
           ELSE 'Low Cost'
       END AS Cost_Category
FROM Treatments;

#Patients who booked multiple appointments
SELECT p.full_name,
       COUNT(a.appointment_id) AS Total_Appointments
FROM Patients p
JOIN Appointments a
ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.full_name
HAVING COUNT(a.appointment_id) > 1
ORDER BY Total_Appointments DESC;

#Pending appointments
SELECT *
FROM Appointments
WHERE UPPER(status) = 'PENDING';

#Unpaid bills
SELECT bill_id,
       patient_id,
       amount,
       payment_status
FROM Billing
WHERE UPPER(payment_status) IN ('UNPAID', 'PENDING');

#Compare treatment cost and billing amount
SELECT t.treatment_type,
       t.cost AS Treatment_Cost,
       b.amount AS Bill_Amount,
       b.amount - t.cost AS Difference
FROM Treatments t
JOIN Billing b
ON t.treatment_id = b.treatment_id;

#Calculate appointment completion percentage
SELECT
    COUNT(*) AS Total_Appointments,
    SUM(CASE
        WHEN UPPER(status) = 'COMPLETED' THEN 1
        ELSE 0
    END) AS Completed_Appointments,
    ROUND(
        SUM(CASE
            WHEN UPPER(status) = 'COMPLETED' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Completion_Percentage
FROM Appointments;



####Project Insights

Analysis        	Insight to identify

Patient Gender	    Which gender represents the largest patient group
Appointment Status	Whether appointments are mostly completed, pending, or cancelled
Doctor Workload  	Which doctors handle the most appointments
Specialization	    Which specialties have the highest doctor availability
Treatment Cost	    Which treatment types have the highest average cost
Billing         	Total billing generated by the hospital
Payment Method	    Which payment method is most frequently used
Payment Status	    How much billing is paid versus unpaid
Monthly Trends  	Which months have the highest appointment volume
Patient Visits	    Which patients visit the hospital most frequently

### Recommendations

1. Appointment Management: Improve reminders and scheduling if pending or cancelled appointments are high.
2. Doctor Workload: Redistribute appointments if a few doctors handle a disproportionate workload.
3. Billing Management: Follow up on unpaid or pending bills.
4. Financial Planning: Review expensive treatment categories and billing patterns.
5. Resource Allocation: Plan staffing and facilities according to monthly appointment demand.
6. Data Quality: Maintain consistent patient, doctor, appointment, and billing records.