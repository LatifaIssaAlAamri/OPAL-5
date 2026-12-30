USE support_ticket;

-- Task 1 [INNER JOIN: Tickets and categories]
SELECT ticket_number, category_id FROM ticket;
SELECT category_id, category_name FROM ticket_category;

SELECT t.ticket_number, c.category_name
FROM ticket t
INNER JOIN ticket_category c ON t.category_id = c.category_id
ORDER BY t.ticket_number;

-- Task 2 [Three-table JOIN: Tickets and agents]
SELECT * FROM ticket_assignment;
SELECT user_id, email FROM users;

SELECT t.ticket_number, u.email AS agent_email,
       a.responsibility
FROM ticket t
INNER JOIN ticket_assignment a ON t.ticket_id = a.ticket_id
INNER JOIN users u ON a.agent_id = u.user_id
ORDER BY t.ticket_number, u.email;

-- Task 3 [LEFT JOIN: All categories and tickets]
SELECT * FROM ticket_category;
SELECT ticket_number, category_id FROM ticket;

SELECT c.category_name, t.ticket_number
FROM ticket_category c
LEFT JOIN ticket t ON c.category_id = t.category_id
ORDER BY c.category_name, t.ticket_number;

-- Task 4 [LEFT JOIN: Categories without tickets]
SELECT category_id FROM ticket;
SELECT category_id, category_name FROM ticket_category;

SELECT c.category_id, c.category_name
FROM ticket_category c
LEFT JOIN ticket t ON c.category_id = t.category_id
WHERE t.ticket_id IS NULL
ORDER BY c.category_id;

-- Task 5 [Task 5 – RIGHT JOIN: Tags and tickets]
SELECT * FROM tag;
SELECT * FROM ticket_tag;

SELECT tg.tag_name, tt.ticket_id
FROM ticket_tag tt
RIGHT JOIN tag tg ON tt.tag_id = tg.tag_id
ORDER BY tg.tag_name, tt.ticket_id;

-- Task 6 [FULL OUTER JOIN: Categories and tickets]
SELECT c.category_name, t.ticket_number
FROM ticket_category c
FULL OUTER JOIN ticket t ON c.category_id = t.category_id
ORDER BY c.category_name, t.ticket_number;

-- Task 7 [CROSS JOIN: Tags and roles]
SELECT COUNT(*) FROM tag;
SELECT COUNT(*) FROM role;

SELECT tg.tag_name, r.role_name
FROM tag tg
CROSS JOIN role r
ORDER BY tg.tag_name, r.role_name;

-- Task 8 [SELF JOIN: Child and parent categories]
SELECT category_id, category_name, parent_category_id
FROM ticket_category;

SELECT c.category_name AS child_category,
       p.category_name AS parent_category
FROM ticket_category c
INNER JOIN ticket_category p
    ON c.parent_category_id = p.category_id
ORDER BY c.category_name;

-- Task 9 [Many-to-many JOIN: Tickets and tags]
SELECT * FROM ticket_tag;

SELECT t.ticket_number, tg.tag_name
FROM ticket_tag tt
INNER JOIN ticket t ON tt.ticket_id = t.ticket_id
INNER JOIN tag tg ON tt.tag_id = tg.tag_id
ORDER BY t.ticket_number, tg.tag_name;

-- Task 10 [Four-table JOIN: Ticket and customer details]
SELECT ticket_number, requester_id, category_id FROM ticket;
SELECT user_id, email FROM users;
SELECT user_id, company_name FROM customer_profile;
SELECT * FROM ticket_category;

SELECT t.ticket_number, u.email AS customer_email, cp.company_name, c.category_name
FROM ticket t
INNER JOIN users u ON t.requester_id = u.user_id
INNER JOIN customer_profile cp ON u.user_id = cp.user_id
INNER JOIN ticket_category c ON t.category_id = c.category_id
ORDER BY t.ticket_number;

-- Task 11 [INNER and LEFT JOIN: Messages and attachments]
SELECT * FROM ticket_message;
SELECT * FROM ticket_attachment;

SELECT m.message_id, t.ticket_number, u.email AS author_email, a.file_name
FROM ticket_message m
INNER JOIN ticket t ON m.ticket_id = t.ticket_id
INNER JOIN users u ON m.author_id = u.user_id
LEFT JOIN ticket_attachment a ON m.message_id = a.message_id
ORDER BY m.message_id, a.file_name;

-- Task 12 [LEFT JOIN with a condition in ON]
SELECT ticket_id, message_body, is_internal
FROM ticket_message;

SELECT t.ticket_number, m.message_body AS public_message
FROM ticket t
LEFT JOIN ticket_message m ON t.ticket_id = m.ticket_id
AND m.is_internal = 0
ORDER BY t.ticket_number, m.message_id;