USE help_desk;

-- Task 1 [INNER JOIN: Tickets and teams]
select * from ticket
select * from team

SELECT t.ticket_number, tm.team_name
FROM ticket t
INNER JOIN team tm ON t.team_id = tm.team_id
ORDER BY t.ticket_number;

-- Task 2 [Three-table JOIN]
select * from ticket
select * from team
select * from department

SELECT t.ticket_number, tm.team_name, d.department_name
FROM ticket t
INNER JOIN team tm ON t.team_id = tm.team_id
INNER JOIN department d ON tm.department_id = d.department_id
ORDER BY t.ticket_number;

-- Task 3 [LEFT JOIN: All teams and tickets]
select * from ticket
select * from team

SELECT tm.team_name, t.ticket_number
FROM team tm
LEFT JOIN ticket t ON tm.team_id = t.team_id
ORDER BY tm.team_name, t.ticket_number;

-- Task 4 [LEFT JOIN: Teams without tickets]
SELECT tm.team_id, tm.team_name
FROM team tm
LEFT JOIN ticket t ON tm.team_id = t.team_id
WHERE t.ticket_id IS NULL
ORDER BY tm.team_id;

-- Task 5 [RIGHT JOIN: Users and assignments]
SELECT u.email AS user_email, a.ticket_id, a.responsibility
FROM ticket_assignment a
RIGHT JOIN [user] u ON a.technician_id = u.user_id
ORDER BY u.email, a.ticket_id;

-- Task 6 [FULL OUTER JOIN: Teams and tickets]
SELECT tm.team_name, t.ticket_number
FROM team tm
FULL OUTER JOIN ticket t ON tm.team_id = t.team_id
ORDER BY tm.team_name, t.ticket_number;

-- Task 7 [CROSS JOIN: Teams and roles]
SELECT tm.team_name, r.role_name
FROM team tm
CROSS JOIN role r
ORDER BY tm.team_name, r.role_name;

-- Task 8 [SELF JOIN: Users sharing the same role]
SELECT u1.email AS user1_email,
       u2.email AS user2_email,
       u1.role_id
FROM [user] u1
INNER JOIN [user] u2 ON u1.role_id = u2.role_id
AND u1.user_id < u2.user_id
ORDER BY u1.user_id, u2.user_id;

-- Task 9 [Many-to-many JOIN: Team members]
SELECT tm.team_name, u.email AS member_email,
       m.team_role
FROM team_member m
INNER JOIN team tm ON m.team_id = tm.team_id
INNER JOIN [user] u ON m.user_id = u.user_id
ORDER BY tm.team_name, u.email;

-- Task 10 [Four-table JOIN: Ticket assignments]
SELECT t.ticket_number, tm.team_name,
       u.email AS technician_email,
       a.responsibility AS assignment_role
FROM ticket t
INNER JOIN team tm ON t.team_id = tm.team_id
INNER JOIN ticket_assignment a ON t.ticket_id = a.ticket_id
INNER JOIN [user] u ON a.technician_id = u.user_id
ORDER BY t.ticket_number, u.email;

-- Task 11 [LEFT JOIN: Tickets, assets and SLA]
SELECT t.ticket_number, a.asset_tag, s.breached
FROM ticket t
LEFT JOIN asset a ON t.asset_id = a.asset_id
LEFT JOIN ticket_sla s ON t.ticket_id = s.ticket_id
ORDER BY t.ticket_number;

-- Task 12 [LEFT JOIN with a condition in ON]
SELECT t.ticket_number, c.content AS internal_comment,
       u.email AS author_email
FROM ticket t
LEFT JOIN ticket_comment c ON t.ticket_id = c.ticket_id
AND c.is_internal = 1
LEFT JOIN [user] u ON c.user_id = u.user_id
ORDER BY t.ticket_number, c.comment_id;

