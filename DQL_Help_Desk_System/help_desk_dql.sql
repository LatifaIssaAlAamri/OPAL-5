USE help_desk;

-- Task 1
SELECT * FROM ticket;

-- Task 2
SELECT ticket_number AS ticket_no
FROM ticket
ORDER BY ticket_number ASC;

-- Task 3
SELECT * FROM ticket
WHERE status = 'Open';

-- Task 4
SELECT * FROM ticket
WHERE status = 'Open'
AND (priority = 'High' OR priority = 'Critical');

-- Task 5
SELECT * FROM ticket
WHERE asset_id IS NULL;

-- Task 6
SELECT * FROM ticket
WHERE ticket_number LIKE 'INC%';

-- Task 7
SELECT * FROM asset
WHERE asset_tag LIKE '%02';

-- Task 8
SELECT * FROM [user]
WHERE first_name LIKE '%a%';

-- Task 9
SELECT * FROM asset
WHERE status = 'Available'
AND assigned_to IS NULL;

-- Task 10
SELECT sla_id, ticket_id, target_response_min, target_resolution_min
FROM ticket_sla
WHERE breached = 1;

-- Task 11
SELECT TOP 2 *
FROM ticket
ORDER BY ticket_id DESC;

-- Task 12
SELECT TOP 1 *
FROM ticket_sla
WHERE target_response_min IS NOT NULL
ORDER BY target_response_min ASC, sla_id ASC;