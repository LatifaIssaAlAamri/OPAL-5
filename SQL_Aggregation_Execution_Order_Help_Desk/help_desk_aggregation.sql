USE help_desk;

-- Task 1
SELECT COUNT(*) AS ticket_count
FROM ticket;

-- Task 2
SELECT COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'Open';

-- Task 3
SELECT COUNT(DISTINCT requester_id) AS requester_count
FROM ticket;

-- Task 4
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count ASC, team_id ASC;

-- Task 5
SELECT MIN(target_response_min) AS min_response, MAX(target_response_min) AS max_response
FROM ticket_sla;

-- Task 6
SELECT ticket_id, COUNT(*) AS assignment_count
FROM ticket_assignment
GROUP BY ticket_id
HAVING COUNT(*) > 1
ORDER BY ticket_id;

-- Task 7
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
WHERE priority IN ('High', 'Critical')
GROUP BY team_id
ORDER BY team_id;

-- Task 8
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
HAVING COUNT(*) > 1
ORDER BY team_id;

-- Task 9
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count DESC, team_id ASC;

-- Task 10 (A)
SELECT tm.team_name, t.ticket_number
FROM team tm
LEFT JOIN ticket t ON tm.team_id = t.team_id
WHERE t.status = 'Open'
ORDER BY tm.team_id, t.ticket_id;

-- Task 10 (B)
SELECT tm.team_name, t.ticket_number
FROM team tm
LEFT JOIN ticket t ON tm.team_id = t.team_id
AND t.status = 'Open'
ORDER BY tm.team_id, t.ticket_id;

SELECT * FROM team;
SELECT * FROM ticket;

-- Task 11
SELECT TOP 2 team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count DESC, team_id ASC;

-- Task 12
SELECT t.team_id, COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.team_id
HAVING COUNT(*) > 1
ORDER BY t.team_id;