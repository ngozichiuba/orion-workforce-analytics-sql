# Orion Data Systems Workforce Analytics Report

![Orion_workforce_analytics header_images](header%20image.png)

## Executive Summary
Orion Data Systems' workforce database holds 107 employees across 25 countries, with a total salary cost of 691,400 and an average salary of 6,461.68. Most staff work in just two departments, and many departments have no staff at all.

Three patterns stand out. Staffing is concentrated: Shipping and Sales employ 79 of the 106 staff assigned to a department (74.5%). Pay varies widely: Executive averages 19,333.33, while Shipping, the largest department, averages 3,475.56. Many departments are empty: 16 of the 27 departments have no employees. The analysis gives HR and Strategy a starting point for reviewing pay and department structure.

## Business Context
Orion Data Systems is a multinational consulting and technology firm headquartered in San Francisco, with offices across Europe, Asia and the Americas. The HR and Strategy team needs insight from its workforce database to support decisions on headcount, pay and organisation. As a junior data analyst, I answered ten business questions using SQL. This is a course capstone project, and the company and data are fictional.

## Objectives
- Assess how the workforce is distributed across departments, and who leads each one.
- Compare average salaries across departments and classify employees into Low, Medium and High salary bands.
- Identify high earners and rank employees by salary within their departments.
- Analyze pay and headcount by job role and by country.

## Data Overview
The data comes from four tables in a MySQL schema named capstone: employees (107 rows), departments (27 rows), jobs (19 rows) and countries (25 rows). Employees link to departments, jobs and countries through ID columns and each employee record carries the name of the manager for their department. The data covers 11 departments with staff, 19 job roles and 25 countries

## Key Findings
- Shipping has the highest headcount with 45 employees, followed by Sales with 34.
- 16 of 27 departments have no employees.
- Executive has the highest average salary (19,333.33) and Shipping the lowest (3,475.56).
- Salary bands split into 49 Low, 43 Medium and 15 High earners.
- 51 employees earn above the company average of 6,461.68.
- Four job titles average above 12,000: President, Administration Vice President, Marketing Manager and Sales Manager.
- Switzerland has the highest salary cost (75,100), and the top five countries account for 258,400 of the 691,400 total.
- Every one of the 19 job roles has at least one employee, so there are no workforce gaps.

## Data Preparation
- Created the schema capstone in MySQL Workbench and imported the four CSV files as tables.
- Previewed each table with SELECT * to check the columns and values.
- Noted that one employee has department ID 0, which matches no department. Queries that join to departments exclude that employee, so department headcounts total 106 instead of 107. Company-wide results, such as the salary bands, average and rankings, include all 107.

## Detailed Findings and Analysis

### Workforce Distribution and Department Leaders
Orion Data Systems has 107 employees. Of these, 106 are assigned to 11 departments, and one (ID 178) sits in department 0, which is not in the departments table.
Shipping (45 employees) and Sales (34) hold 75% of the department-assigned staff. The other nine departments have 1 to 6 employees each. Shipping's size comes from its clerks, who make up 40 of its 45 staff.
Each department has one manager. Michael Johnson manages Shipping and Sophia Martinez manages Sales, so they carry the widest spans of control. David Jacobs (Finance) and Rebecca Chen (Purchasing) manage 6 each, and Cynthia Morrison (IT) manages 5. Anthony Rodriguez (Executive) manages 3. The remaining five departments have 1 to 2 employees each. The other 16 of the 27 departments have no employees.

### Salary Comparison and Bands
The company average salary is 6,461.68. Executive has the highest department average (19,333.33) but only 3 employees. Accounting (10,150), Public Relations (10,000) and Marketing (9,500) follow, then Sales (8,955.88) and Finance (8,600). Shipping has the lowest average (3,475.56), just below Purchasing (4,150) and Administration (4,400). Because Shipping is also the largest department, its low pay affects far more people than Executive's high average does.
By band, 49 employees (46%) earn under 5,000 (Low), 43 (40%) earn 5,000 to 10,000 (Medium), and 15 (14%) earn above 10,000 (High). Of the 49 in the Low band, 45 are Shipping and Purchasing clerks.

### High Earners and Employee Ranking
51 of the 107 employees (48%) earn above the company average of 6,461.68. Sales accounts for 30 of them, which is 30 of its 34 staff. Steven King, the President, earns the most at 24,000, followed by Neena Kochhar and Lex De Haan at 17,000 each.
Within departments, the top earner is usually the manager: John Russell in Sales (14,000), Michael Hartstein in Marketing (13,000), and Nancy Greenberg and Shelley Higgins in Finance and Accounting (12,000 each). Shipping's highest salary is only 8,200.

### Job Role Analysis
Average salary by job title ranges from 24,000 for the President down to 2,780 for Purchasing Clerks. Four titles average above 12,000: President (24,000), Administration Vice President (17,000), Marketing Manager (13,000) and Sales Manager (12location.inance Manager and Accounting Manager average exactly 12,000, so they do not pass the threshold. 
Sales Representative is the most common role, with 30 employees. All 19 job roles have at least one employee, so there are no workforce gaps.

### Country-Level Analysis
Orion has employees in all 25 countries. Switzerland leads on headcount (11 employees), spread over 5 departments, and on salary cost (75,100). Italy follows at 52,100 and Israel at 45,200. The top five countries (Switzerland, Italy, Israel, Argentina, China) account for 37% of total salary cost.
Headcount doesn't always match cost. Argentina has only 4 employees but ranks fourth at 43,600, and Israel has 5 employees and ranks third. At the bottom are the United Kingdom (2,200), France (2,500) and Zambia (9,500), each with 1 or 2 staff. Most countries have 2 to 4 departments represented. Departments have no country field, so these counts are based on where each department's employees are located.

## Recommendations
- Review pay in Shipping and Purchasing, where large clerk teams sit well below the company average of 6,462.
- Review the empty departments. Confirm whether the 16 departments with no staff are still active, and retire or staff them.
- Assign the unplaced employee. Give the employee with department ID 0 a valid department so that department reports cover all 107 staff.
- Freeze base salary increases for the 15 employees earning above 10,000, because they make up 29% of total payroll.
- Compare country salary cost with headcount. Large gaps, such as Switzerland against France, need headcount figures to show whether they come from team size or pay levels.
- Add a country or location lookup to the departments table so country-level reporting does not rely on employee location.

## Tools Used
- MySQL: schema design, data loading and all analysis queries
- MySQL Workbench: query development
- SQL techniques: JOINs, GROUP BY, CASE, subqueries, CTEs, window functions (ROW_NUMBER)
- All steps were done in MySQL. The full script is in the repository:
[My_ script.sql](Ngozi_Chiuba_wk6.sql)
  
## Conclusion
Orion's workforce is concentrated in Shipping and Sales, with a wide pay gap between Executive and the largest department. Every job role is filled, but 16 departments have no staff and one employee has no department. Reviewing pay in Shipping and tidying the department structure would give HR and Strategy the clearest next steps.
