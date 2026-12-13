USE ProjectTaskManagementDB;
GO
/* Part 1: Modifying Data */
-- INSERT statements:

-- 1) clients
INSERT INTO clients (client_name, email, phone, company, created_date)
VALUES
('Farah Gamal', 'farah.gamal@gmail.com', '01094193970', 'Tech Solutions', '2023-01-15'),
('Gamila Ahmed', 'gamilaahmed87@gmail.com', '01123456789', 'Global Trade', '2014-02-01'),
('Youssef Mohamed', 'youssef.mohamed@gmail.com', '01234567890', 'Smart Systems', '2020-03-10'),
('Ziad Mahmoud', 'ziad.mahmoud@gmail.com', '01211122233', 'Delta Group', '2026-04-05'),
('Mohamed Ali', 'mohamedali35@gmail.com', '01544455566', 'Alpha Inc', '2019-05-20'),
('Sama Omar', 'sama.omar@gmail.com', '01099988877', 'Creative Agency', '2024-06-12'),
('Yomna Tarek', 'yomna.tarek@gmail.com', '01155566677', 'Future Tech', '2026-07-01'),
('Ali Ibrahim', 'ali.ibrahim@gmail.com', '01277788899', 'Pioneer Systems', '2021-07-18'),
('Yassin Khaled', 'yassin.khaled@gmail.com', '01033344455', 'Nexus Media', '2012-08-22'),
('Assem Sherif', 'assemsherif1@gmail.com', '01144433322', 'Horizon Group', '2009-09-05'),
('Hana Ahmed', 'hanaah991@gmail.com', '01012345678', 'Tech Life', '2014-10-15');
GO

-- 2) Employees
INSERT INTO Employees (firstname, lastname, email, job_title, salary, hire_date, is_active)
VALUES
('Ahmed', 'Ali', 'ahmed.ali@test.com', 'Software Engineer', 5000.00, '2023-01-15', 1),
('Mona', 'Hassan', 'mona.hassan@test.com', 'HR Specialist', 7500.50, '2022-05-20', 1),
('Omar', 'Khaled', 'omar.khaled@test.com', 'Sales Manager', 6000.00, '2021-11-01', 0),
('Sara', 'Mahmoud', 'sara.mahmoud@test.com', 'Accountant', 8000.00, '2023-03-10', 1),
('Youssef', 'Ibrahim', 'youssef.ibrahim@test.com', 'Data Analyst', 6500.00, '2023-08-01', 1),
('Nourhan', 'Adel', 'nourhan.adel@test.com', 'UI/UX Designer', 7000.00, '2022-09-15', 1),
('Karim', 'Mostafa', 'karim.mostafa@test.com', 'DevOps Engineer', 9000.00, '2020-04-12', 1),
('Hoda', 'Samir', 'hoda.samir@test.com', 'Marketing Specialist', 5500.00, '2023-06-05', 0),
('Tarek', 'Nabil', 'tarek.nabil@test.com', 'Network Admin', 5800.00, '2021-02-28', 1),
('Rana', 'Emad', 'rana.emad@test.com', 'QA Engineer', 6200.00, '2023-10-01', 1),
('Ziad', 'Fathy', 'ziad.fathy@test.com', 'Backend Developer', 8500.00, '2022-12-10', 1),
('Farida', 'Osama', 'farida.osama@test.com', 'Project Manager', 11000.00, '2019-07-01', 1);
GO

-- 3) TEAMS 
INSERT INTO TEAMS (teamName, createdDate, teamLeaderID)
VALUES
('DevOps Team', '2021-01-10', 7),
('UX/UI Team', '2023-03-15', 6),
('Data Analytics Team', '2024-02-01', 5),
('Software Development Team', '2024-05-20', 1),
('Backend Team', '2024-09-01', 11);
GO

-- 4) Team_Members
INSERT INTO Team_Members (Member_Team_ID, Member_Employee_Id)
VALUES
(1, 7),
(2, 6),
(3, 5),
(4, 1),
(5, 11),
(1, 1),
(2, 12),
(3, 9),
(4, 10),
(5, 3),
(4, 4);
GO

-- 5) projects
INSERT INTO projects (project_name, client_id, team_id, [start_date], end_date, budget, [status])
VALUES
('database management system', 140, 1, '2026-08-01', '2026-12-31', 45000.00, 'active'),
('e-commerce website', 141, 2, '2026-10-01', '2027-03-31', 120000.00, 'active'),
('client reporting dashboard', 142, 1, '2026-09-15', NULL, 30000.00, 'planning'),
('mobile app redesign', 143, 3, '2026-05-01', '2026-09-30', 75000.00, 'completed'),
('legacy system migration', 144, 2, '2026-06-01', '2026-08-15', 60000.00, 'cancelled');
GO

-- 6) tasks
INSERT INTO tasks (project_id, assigned_to, title, [priority], [status], due_date)
VALUES
(1, 1, 'set up database server environment', 'high', 'done', '2026-09-15'),
(1, 2, 'automate database deployment pipeline', 'high', 'in progress', '2026-11-05'),
(1, 3, 'configure backups and monitoring', 'medium', 'in progress', '2026-11-10'),
(1, NULL, 'write deployment documentation', 'low', 'to do', NULL),
(2, 2, 'design login page wireframes', 'high', 'to do', '2026-11-20'),
(2, 4, 'design user roles and permissions screens', 'medium', 'to do', '2026-11-25'),
(2, 5, 'run usability testing on checkout flow', 'high', 'in progress', '2026-11-15'),
(3, 1, 'gather infrastructure requirements', 'medium', 'done', '2026-10-01'),
(3, NULL, 'plan dashboard deployment milestones', 'low', 'to do', NULL),
(3, 3, 'set up ci/cd pipeline for the dashboard', 'medium', 'to do', '2026-12-01');
GO

-- 7) Time_Logs 
INSERT INTO Time_Logs (taskID, employeeID, logDate, hoursWorked, notes)
VALUES
(1, 1, '2026-08-05', 4.50, 'Prepared the server environment'),
(1, 1, '2026-08-12', 6.00, 'Set up user access for the environment'),
(1, 1, '2026-09-10', 3.25, 'Final testing of the environment'),
(2, 2, '2026-10-05', 5.00, 'Started working on the deployment pipeline'),
(2, 2, '2026-10-12', 7.50, NULL),
(3, 3, '2026-10-15', 4.00, 'Configured backups and monitoring'),
(7, 5, '2026-10-18', 6.50, 'Tested the checkout flow with 5 users'),
(8, 1, '2026-09-28', 3.00, 'Collected infrastructure requirements'),
(8, 1, '2026-09-30', 2.50, NULL);
GO


-- UPDATE statements:
-- Task 1: UPDATE #1 with WHERE | Abdullah Shady
-- TODO
UPDATE tasks
SET [status] = 'done'
WHERE id = 3;
GO

-- Task 2: UPDATE #2 with WHERE | Sara Mostafa Ismail Mohamed
-- TODO
UPDATE Employees
SET salary = 10000
WHERE EmployeeID = 4;
GO


-- DELETE statements:
-- Task 3: DELETE #1 with WHERE | Omar Mohamed Salah Eldin Awad
-- TODO
DELETE FROM tasks
WHERE [status] = 'to do'
  AND [priority] = 'low'
  AND assigned_to IS NULL;
GO

-- Task 4: DELETE #2 with WHERE | Shahd Nehad Mohamed
DELETE FROM Time_Logs
WHERE notes IS NULL;
GO


-- TRUNCATE statement
-- Task 5: TRUNCATE on a copy table | Amr Khaled Mohamed Abdelghany
-- TODO
SELECT * INTO Projects_Copy
FROM projects;

TRUNCATE TABLE Projects_Copy;
GO



/* Part 2: SELECT & Subqueries */

-- Task 6: SELECT #1: AND / OR with ORDER BY ASC | Abdullah Shady
-- TODO
SELECT id, title, [priority], [status], due_date
 FROM tasks
 WHERE ([priority] = 'high' OR [priority] = 'medium')
 AND [status] <> 'done'
 ORDER BY due_date ASC;
GO

-- Task 7: SELECT #2: LIKE with ORDER BY DESC | Malak Tarek Ahmed Mohamed
select firstname, lastname,Email,salary
  from Employees
  where Email like '%@test.com'
  order by salary DESC;
GO

-- Task 8: SELECT #3: IN or BETWEEN | Farah Gamal Mohamed Abdelrahman
select id 
from clients 
where id between 140 and 155;
GO


-- Subqueries:
-- Task 9: Subquery | Abdullah Shady
-- TODO
SELECT firstname, lastname, job_title, salary
 FROM Employees
 WHERE salary > (SELECT AVG(salary) FROM Employees)
 ORDER BY salary DESC; 
GO



/* Part 3: Joins */

-- Task 10: INNER JOIN | Malak Tarek Ahmed Mohamed
Select T.teamName,E.firstname, E.lastname
  From Teams T
  INNER JOIN Employees E on T.teamLeaderID= E.EmployeeID;
GO

-- Task 11: LEFT JOIN | Farah Gamal Mohamed Abdelrahman
select clients.id,clients.client_name,projects.project_name
from clients
left join projects
on clients.id=projects.client_id;
GO

-- Task 12: RIGHT JOIN | Farah Gamal Mohamed Abdelrahman
select clients.id,clients.client_name,projects.project_name
from clients
right join projects
on clients.id = projects.client_id;
GO

-- Task 13: FULL OUTER JOIN | Amr Khaled Mohamed Abdelghany
-- TODO
SELECT c.id AS [Client ID],
       c.client_name AS [Client Name],
       p.id AS [Project ID],
       p.project_name AS [Project Name],
       p.[status] AS [Project Status]
FROM clients c
FULL OUTER JOIN projects p
    ON c.id = p.client_id;
GO

-- Task 14: JOIN of 3 tables | Malak Tarek Ahmed Mohamed
SELECT P.project_name,T.title As Task_title, E.firstname,E.lastname
  From projects P
  INNER JOIN tasks T on P.id= T.project_ID
  INNER JOIN Employees E on T.assigned_to =E.employeeID;
GO

/* Part 4: Aggregation & Grouping */

-- Task 15: COUNT | Abdullah Shady
-- TODO
SELECT COUNT(*) AS [Total Active Projects]
 FROM projects
 WHERE [status] = 'active';  
GO

-- Task 16: SUM | Omar Mohamed Salah Eldin Awad
-- TODO
SELECT SUM(hoursWorked) AS [Total Hours Worked]
FROM Time_Logs;
GO

-- Task 17: AVG | Shahd Nehad Mohamed
SELECT AVG(hoursWorked) AS [Average Hours Worked]
FROM Time_Logs;
GO

-- Task 18: MAX | Sara Mostafa Ismail Mohamed
-- TODO
SELECT MAX(budget) AS [Highest Project Budget]
FROM Projects;
GO

-- Task 19: MIN | Shahd Nehad Mohamed
SELECT MIN(salary) AS [Lowest Salary]
FROM Employees
WHERE is_active = 1;
GO

-- Task 20: GROUP BY | Sara Mostafa Ismail Mohamed
-- TODO
SELECT project_id, COUNT(*) AS [Total Tasks]
FROM Tasks
GROUP BY project_id;

GO

-- Task 21: HAVING | Omar Mohamed Salah Eldin Awad
-- TODO
SELECT taskID, SUM(hoursWorked) AS [Total Task Hours]
FROM Time_Logs
GROUP BY taskID
HAVING SUM(hoursWorked) > 6.00;
GO



/* Part 5: Views */

-- Task 22: View on a single table: vw_ActiveEmployees | Amr Khaled Mohamed Abdelghany
-- TODO
CREATE VIEW vw_ActiveEmployees AS
SELECT EmployeeID,
       firstname,
       lastname,
       Email,
       job_title,
       salary,
       hire_date
FROM Employees
WHERE is_active = 1;
GO

-- Task 23: View with JOIN or GROUP BY: vw_ProjectDetails | Shahd Nehad Mohamed
CREATE VIEW vw_ProjectDetails AS
SELECT 
    p.id AS [Project ID],
    p.project_name AS [Project Name],
    c.client_name AS [Client Name],
    t.teamName AS [Team Name],
    p.budget AS [Budget],
    p.[status] AS [Status],
    COUNT(tk.id) AS [Total Tasks]
FROM projects p
INNER JOIN clients c ON p.client_id = c.id
INNER JOIN TEAMS t ON p.team_id = t.teamID
LEFT JOIN tasks tk ON p.id = tk.project_id
GROUP BY 
    p.id, p.project_name, c.client_name, t.teamName, p.budget, p.[status];
GO

-- SELECT FROM VIEW:
-- Task 24: SELECT from both views | Omar Mohamed Salah Eldin Awad
-- TODO
SELECT * FROM vw_ActiveEmployees;
SELECT * FROM vw_ProjectDetails;
GO

-- DROP one VIEW:
-- Task 25: DROP VIEW vw_ActiveEmployees | Sara Mostafa Ismail Mohamed
-- TODO
  DROP VIEW vw_ActiveEmployees;
GO
