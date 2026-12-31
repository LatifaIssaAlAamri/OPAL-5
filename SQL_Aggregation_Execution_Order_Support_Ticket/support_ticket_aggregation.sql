USE support_ticket;

-- Task 1
SELECT * FROM ticket;

SELECT COUNT(*) AS ticket_count
FROM ticket;

-- Task 2
SELECT ticket_id, status FROM ticket;

SELECT COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'OPEN';

-- Task 3
SELECT ticket_id, requester_id FROM ticket;

SELECT COUNT(DISTINCT requester_id) AS requester_count
FROM ticket;

-- Task 4
SELECT ticket_id, category_id FROM ticket;

SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count ASC, category_id ASC;

-- Task 5
SELECT * FROM ticket_tag;

SELECT MIN(tag_id) AS min_tag_id, MAX(tag_id) AS max_tag_id
FROM ticket_tag;

-- Task 6
SELECT ticket_id, tag_id FROM ticket_tag;

SELECT ticket_id, COUNT(*) AS tag_count
FROM ticket_tag
GROUP BY ticket_id
HAVING COUNT(*) > 1
ORDER BY ticket_id;

-- Task 7
SELECT ticket_id, category_id, status FROM ticket;

SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'OPEN'
GROUP BY category_id
ORDER BY category_id;

-- Task 8
SELECT ticket_id, category_id FROM ticket;

SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
HAVING COUNT(*) > 1
ORDER BY category_id;

-- Task 9
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count DESC, category_id ASC;

--Task 10
SELECT * FROM ticket_category;
SELECT * FROM ticket;
-- Task 10 (A) [WHERE]
SELECT c.category_name, t.ticket_number
FROM ticket_category c
LEFT JOIN ticket t ON c.category_id = t.category_id
WHERE t.status = 'OPEN'
ORDER BY c.category_id, t.ticket_id;
-- Task 10 (B) [ON]
SELECT c.category_name, t.ticket_number
FROM ticket_category c
LEFT JOIN ticket t ON c.category_id = t.category_id
AND t.status = 'OPEN'
ORDER BY c.category_id, t.ticket_id;

-- Task 11
SELECT TOP 2 category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count DESC, category_id ASC;

-- Task 12
SELECT c.category_id, COUNT(*) AS ticket_count
FROM ticket_category c
INNER JOIN ticket t ON t.category_id = c.category_id
GROUP BY c.category_id
HAVING COUNT(*) > 1
ORDER BY c.category_id;