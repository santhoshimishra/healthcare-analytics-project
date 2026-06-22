-- =====================================================
-- PROJECT 2 : HEALTHCARE ANALYTICS DASHBOARD
-- =====================================================

-- =====================================================
-- DASHBOARD 1 : EXECUTIVE DASHBOARD
-- =====================================================

-- Total Admissions
SELECT COUNT(admission_id) AS total_admissions
FROM admissions;

-- Total Patients
SELECT COUNT(DISTINCT patient_id) AS total_patients
FROM admissions;

-- Total Revenue
SELECT SUM(treatment_cost) AS total_revenue
FROM admissions;

-- Average Length of Stay
SELECT ROUND(
       AVG(discharge_date - admission_date),2
       ) AS avg_length_of_stay
FROM admissions;

-- Admissions by Department
SELECT d.department_name,
       COUNT(a.admission_id) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_admissions DESC;

-- Monthly Admission Trend
SELECT EXTRACT(MONTH FROM admission_date) AS month,
       COUNT(admission_id) AS total_admissions
FROM admissions
GROUP BY month
ORDER BY month;

-- Admission Type Distribution
SELECT admission_type,
       COUNT(admission_id) AS total_admissions
FROM admissions
GROUP BY admission_type
ORDER BY total_admissions DESC;

-- Top 10 Doctors Workload
SELECT d.doctor_name,
       COUNT(a.admission_id) AS total_cases
FROM admissions a
JOIN doctors d
ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_name
ORDER BY total_cases DESC
LIMIT 10;


-- =====================================================
-- DASHBOARD 2 : DEPARTMENT ANALYTICS
-- =====================================================

-- Total Departments
SELECT COUNT(DISTINCT department_id)
AS total_departments
FROM departments;

-- Top Disease Cases
SELECT disease,
       COUNT(*) AS total_cases
FROM admissions
GROUP BY disease
ORDER BY total_cases DESC;

-- Average Treatment Cost
SELECT ROUND(
       AVG(treatment_cost),2
       ) AS avg_treatment_cost
FROM admissions;

-- Revenue by Department
SELECT d.department_name,
       SUM(a.treatment_cost) AS total_revenue
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_revenue DESC;

-- Top 5 Diseases
SELECT disease,
       COUNT(admission_id) AS total_cases
FROM admissions
GROUP BY disease
ORDER BY total_cases DESC
LIMIT 5;

-- Room Type Analysis
SELECT room_type,
       COUNT(admission_id) AS total_admissions
FROM admissions
GROUP BY room_type
ORDER BY total_admissions DESC;

-- Department Utilization
SELECT d.department_name,
       COUNT(a.admission_id) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_admissions DESC;


-- =====================================================
-- DASHBOARD 3 : FINANCIAL ANALYTICS
-- =====================================================

-- Total Revenue
SELECT SUM(treatment_cost)
AS total_revenue
FROM admissions;

-- Average Treatment Cost
SELECT ROUND(
       AVG(treatment_cost),2
       ) AS avg_treatment_cost
FROM admissions;

-- Highest Revenue Department
SELECT d.department_name,
       SUM(a.treatment_cost) AS total_revenue
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_revenue DESC
LIMIT 1;

-- Revenue by Payment Method
SELECT payment_method,
       SUM(treatment_cost) AS total_revenue
FROM admissions
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- Monthly Revenue Trend
SELECT EXTRACT(MONTH FROM admission_date) AS month,
       SUM(treatment_cost) AS total_revenue
FROM admissions
GROUP BY month
ORDER BY month;

-- Average Cost by Room Type
SELECT room_type,
       ROUND(
       AVG(treatment_cost),2
       ) AS avg_treatment_cost
FROM admissions
GROUP BY room_type
ORDER BY avg_treatment_cost DESC;

-- Revenue by Department
SELECT d.department_name,
       SUM(a.treatment_cost) AS total_revenue
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_revenue DESC;


-- =====================================================
-- SLICER SUPPORT QUERIES
-- =====================================================

-- Department
SELECT DISTINCT department_name
FROM departments
ORDER BY department_name;

-- Admission Type
SELECT DISTINCT admission_type
FROM admissions
ORDER BY admission_type;

-- Gender
SELECT DISTINCT gender
FROM patients
ORDER BY gender;

-- Month
SELECT DISTINCT
       EXTRACT(MONTH FROM admission_date) AS month
FROM admissions
ORDER BY month;

-- =====================================================
-- END OF PROJECT 2
-- =====================================================