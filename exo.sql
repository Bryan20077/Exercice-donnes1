//employés qui n'ont pas d'equipe
SELECT e.id, e.first_name, e.last_name
FROM Employee e
LEFT JOIN belong b ON e.id = b.employee_id
WHERE b.team_id IS NULL;

//employés qui n'ont jamais pris de congés
SELECT e.id, e.first_name, e.last_name
FROM Employee e
LEFT JOIN take t ON e.id = t.employee_id
WHERE t.leave_id IS NULL;

//Liste complète des congés + employé + équipe
SELECT l.id AS leave_id,
       l.start_date,
       l.end_date,
       e.first_name,
       e.last_name,
       te.name AS team_name
FROM Leave l
JOIN take t ON l.id = t.leave_id
JOIN Employee e ON t.employee_id = e.id
LEFT JOIN belong b ON e.id = b.employee_id
LEFT JOIN Team te ON b.team_id = te.id;

//nombre d'employés par contract_type
SELECT contract_type,
       COUNT(*) AS total_employees
FROM Employee
GROUP BY contract_type;

//nombre d'employés en congés aujourd'hui
SELECT COUNT(*) AS employees_on_leave_today
FROM Leave l
WHERE CURRENT_DATE BETWEEN l.start_date AND l.end_date;

//nombre d'employés en congés aujourd'hui+leur equipe
SELECT e.id,
       e.first_name,
       e.last_name,
       te.name AS team_name
FROM Employee e
JOIN take t ON e.id = t.employee_id
JOIN Leave l ON t.leave_id = l.id
LEFT JOIN belong b ON e.id = b.employee_id
LEFT JOIN Team te ON b.team_id = te.id
WHERE CURRENT_DATE BETWEEN l.start_date AND l.end_date;
