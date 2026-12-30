USE support_ticket;

-- Task 1
SELECT * FROM ticket;

-- Task 2
SELECT company_name AS company_name
FROM customer_profile
ORDER BY company_name ASC;

-- Task 3
SELECT * FROM ticket
WHERE status = 'OPEN';

-- Task 4
SELECT * FROM ticket
WHERE channel = 'EMAIL' OR channel = 'CHAT';

-- Task 5
SELECT * FROM ticket_category
WHERE parent_category_id IS NULL;

-- Task 6
SELECT * FROM ticket_message
WHERE ticket_id = 100
ORDER BY created_at ASC, message_id ASC;

-- Task 7
SELECT * FROM ticket_message
WHERE is_internal = 1;

-- Task 8
SELECT * FROM ticket_category
WHERE category_name LIKE 'L%';

-- Task 9
SELECT * FROM customer_profile
WHERE company_name LIKE '%e%';

-- Task 10
SELECT * FROM ticket_attachment
WHERE file_name LIKE '%.png';

-- Task 11
SELECT TOP 2 *
FROM ticket
ORDER BY ticket_number DESC;

-- Task 12
SELECT TOP 3 *
FROM users
ORDER BY first_name ASC, last_name ASC;