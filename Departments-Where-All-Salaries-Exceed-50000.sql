/* Find departments where every employee earns more than 50,000.
 MIN(Salary) must be strictly greater than 50,000.
 COUNT(Salary) = COUNT(*) ensures NULL salaries do not pass as qualifying. */

;WITH DepartmentSalaryCheck AS
(
    SELECT
        Department,
        MIN(Salary) AS MinimumSalary,
        COUNT(*) AS EmployeeCount,
        COUNT(Salary) AS EmployeesWithSalary
    FROM Employee
    GROUP BY Department
)
SELECT Department
FROM DepartmentSalaryCheck
WHERE MinimumSalary > 50000
  AND EmployeesWithSalary = EmployeeCount;
