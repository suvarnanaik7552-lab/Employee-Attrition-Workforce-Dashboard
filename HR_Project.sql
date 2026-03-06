-- ============================================
-- HR Workforce Analytics Project
-- Advanced SQL Analysis Script
-- ============================================

USE HR_Project;

-- 1. Overall Attrition Rate
SELECT 
    COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS AttritionRate
FROM HR_Project;

-- 2. Attrition by Department
SELECT
Department,
COUNT(*) AS EmployeesLeft
FROM HR_Project
WHERE Attrition = 'Yes'
GROUP BY Department
ORDER BY EmployeesLeft DESC;

-- 3. Average Monthly Salary by Department
SELECT 
Department,
AVG(MonthlyIncome) AS AvgSalary
FROM HR_Project
GROUP BY Department
ORDER BY AvgSalary DESC;

-- 4. Attrition by Job Satisfaction 
SELECT 
JobSatisfaction,
COUNT(*) AS EmployeesLeft
FROM HR_Project
WHERE Attrition = 'Yes'
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- 5. Attrition by Years at Company
SELECT 
YearAtCompany,
COUNT(*) AS EmployeesLeft
FROM HR_Project
WHERE Attrition = 'Yes' 
GROUP BY YearAtCompany
ORDER BY YearAtCompany;

-- ===================================
-- End of HR Anaystics Script
-- ===================================