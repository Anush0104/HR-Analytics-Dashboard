-- ==========================================
-- HR Analytics Project - SQL Queries
-- ==========================================

-- Query 1: Create Database
CREATE DATABASE hr_analytics;

-- Query 2: Use Database
USE hr_analytics;

-- Query 3: Show Available Tables
SHOW TABLES;

-- Query 4: Rename Imported Table
RENAME TABLE `wa_fn-usec_-hr-employee-attrition`
TO employee_attrition;

-- ==========================================
-- Basic SQL Queries
-- ==========================================

-- Query 5: Total Number of Employees
SELECT COUNT(*) AS Total_Employees
FROM employee_attrition;

-- Query 6: Employee Attrition Count
SELECT Attrition,
COUNT(*) AS Total_Employees
FROM employee_attrition
GROUP BY Attrition;

-- Query 7: Department-wise Employee Count
SELECT Department,
COUNT(*) AS Total_Employees
FROM employee_attrition
GROUP BY Department;

-- Query 8: Gender Distribution
SELECT Gender,
COUNT(*) AS Total_Employees
FROM employee_attrition
GROUP BY Gender;

-- Query 9: Average Monthly Income
SELECT ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM employee_attrition;

-- Query 10: Highest Monthly Salary
SELECT MAX(MonthlyIncome) AS Highest_Salary
FROM employee_attrition;

-- ==========================================
-- Intermediate SQL Queries
-- ==========================================

-- Query 11: Average Salary by Department
SELECT Department,
ROUND(AVG(MonthlyIncome), 2) AS Average_Salary
FROM employee_attrition
GROUP BY Department;

-- Query 12: Overtime vs Attrition Analysis
SELECT OverTime,
Attrition,
COUNT(*) AS Employees
FROM employee_attrition
GROUP BY OverTime, Attrition;

-- Query 13: Job Satisfaction vs Attrition
SELECT JobSatisfaction,
Attrition,
COUNT(*) AS Employees
FROM employee_attrition
GROUP BY JobSatisfaction, Attrition
ORDER BY JobSatisfaction;

-- ==========================================
-- Advanced SQL Queries
-- ==========================================

-- Query 14: Average Age of Employees
SELECT ROUND(AVG(Age), 2) AS Average_Age
FROM employee_attrition;

-- Query 15: Employees by Job Role
SELECT JobRole,
COUNT(*) AS Total_Employees
FROM employee_attrition
GROUP BY JobRole
ORDER BY Total_Employees DESC;

-- Query 16: Employees by Marital Status
SELECT MaritalStatus,
COUNT(*) AS Total_Employees
FROM employee_attrition
GROUP BY MaritalStatus;

-- Query 17: Work Life Balance Distribution
SELECT WorkLifeBalance,
COUNT(*) AS Employees
FROM employee_attrition
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;

-- Query 18: Average Years at Company
SELECT ROUND(AVG(YearsAtCompany), 2) AS Average_Years_At_Company
FROM employee_attrition;

-- Query 19: Top 5 Highest Paid Employees
SELECT EmployeeNumber,
JobRole,
Department,
MonthlyIncome
FROM employee_attrition
ORDER BY MonthlyIncome DESC
LIMIT 5;

-- Query 20: Department-wise Attrition Count
SELECT Department,
COUNT(*) AS Attrition_Count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY Department
ORDER BY Attrition_Count DESC;


-- Query 21: Average Salary by Gender
SELECT Gender,
ROUND(AVG(MonthlyIncome),2) AS Average_Salary
FROM employee_attrition
GROUP BY Gender;

-- Query 22: Employees by Education Field
SELECT EducationField,
COUNT(*) AS Employees
FROM employee_attrition
GROUP BY EducationField
ORDER BY Employees DESC;

-- Query 23: Average Salary by Job Role
SELECT JobRole,
ROUND(AVG(MonthlyIncome),2) AS Average_Salary
FROM employee_attrition
GROUP BY JobRole
ORDER BY Average_Salary DESC;

-- Query 24: Employees by Business Travel
SELECT BusinessTravel,
COUNT(*) AS Employees
FROM employee_attrition
GROUP BY BusinessTravel;

-- Query 25: Average Performance Rating
SELECT ROUND(AVG(PerformanceRating),2) AS Average_Performance
FROM employee_attrition;

-- Query 26: Average Distance from Home by Department
SELECT Department,
ROUND(AVG(DistanceFromHome),2) AS Avg_Distance
FROM employee_attrition
GROUP BY Department;

-- Query 27: Employees Working Overtime
SELECT OverTime,
COUNT(*) AS Employees
FROM employee_attrition
GROUP BY OverTime;

-- Query 28: Top 10 Most Experienced Employees
SELECT EmployeeNumber,
TotalWorkingYears,
JobRole
FROM employee_attrition
ORDER BY TotalWorkingYears DESC
LIMIT 10;

-- Query 29: Employees by Job Level
SELECT JobLevel,
COUNT(*) AS Employees
FROM employee_attrition
GROUP BY JobLevel
ORDER BY JobLevel;

-- Query 30: Average Training Times Last Year
SELECT ROUND(AVG(TrainingTimesLastYear),2) AS Average_Training
FROM employee_attrition;