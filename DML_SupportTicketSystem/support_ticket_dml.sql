USE support_ticket;

-- 1
INSERT INTO role (role_name)
VALUES ('Admin'), ('Agent'), ('Customer');

-- Verify the results
SELECT * FROM role;

-- 2
INSERT INTO users (role_id, first_name, last_name, email, password_hash)
VALUES
    (2, 'Reem', 'Al Hinai', 'reem@example.com', 'hash1'),
    (2, 'Ali', 'Al Balushi', 'ali@example.com', 'hash2'),
    (3, 'Latifa', 'Al Aamri', 'latifa@example.com', 'hash3'),
    (3, 'Khalid', 'Al Rashdi', 'khalid@example.com', 'hash4');

-- Verify the results
SELECT * FROM users;

-- 3
SET IDENTITY_INSERT customer_profile ON;
INSERT INTO customer_profile (profile_id, user_id, company_name)
VALUES
    (10, 3, 'Acme'),
    (11, 4, 'Globex');
SET IDENTITY_INSERT customer_profile OFF;

-- Verify the results
SELECT * FROM customer_profile;

-- 4
INSERT INTO ticket_category (category_name, parent_category_id)
VALUES ('Billing', NULL);

INSERT INTO ticket_category (category_name, parent_category_id)
VALUES
    ('Invoice', 1),
    ('Technical', NULL);

-- Verify the results
SELECT * FROM ticket_category;

-- 5
SET IDENTITY_INSERT ticket ON;
INSERT INTO ticket (ticket_id, ticket_number, requester_id, category_id,subject, description, channel, status, closed_at)
VALUES
    (100, 'T-100', 3, 2, 'Invoice issue', 'Incorrect invoice amount', 'EMAIL', 'OPEN', NULL),
    (101, 'T-101', 4, 3, 'Technical issue', 'Unable to access the system', 'WEB', 'CLOSED', CURRENT_TIMESTAMP);

SET IDENTITY_INSERT ticket OFF;

-- Verify the results
SELECT * FROM ticket;

-- 6
INSERT INTO ticket_assignment (ticket_id, agent_id, assigned_by, responsibility)
VALUES
    (100, 1, 1, 'Owner'),
    (101, 2, 1, 'Owner');

-- Verify the results
SELECT * FROM ticket_assignment;

-- 7
INSERT INTO tag (tag_name)
VALUES
    ('urgent'),
    ('billing'),
    ('vip');

-- Verify the results
SELECT * FROM tag;

-- 8
INSERT INTO ticket_tag (ticket_id, tag_id, tagged_by)
VALUES
    (100, 1, 1),
    (100, 2, 1),
    (101, 3, 2);

-- Verify the results
SELECT * FROM ticket_tag;

-- 9
INSERT INTO ticket_message (ticket_id, author_id, message_body, is_internal)
VALUES
    (100, 3, 'The invoice amount is incorrect.', 0),
    (100, 1, 'Checking the invoice details.', 1);

-- Verify the results
SELECT * FROM ticket_message;

-- 10
INSERT INTO ticket_attachment (message_id, uploaded_by, file_name, file_path, file_type, file_size_bytes)
VALUES
    (1, 3, 'invoice.pdf', '/attachments/invoice.pdf', 'PDF', 1000),
    (2, 1, 'notes.txt', '/attachments/notes.txt', 'TXT', 500);

-- Verify the results
SELECT * FROM ticket_attachment;

-- Task 1
INSERT INTO users (role_id, first_name, last_name, email, password_hash)
VALUES (3, 'Maryam', 'Al Habsi', 'maryam@example.com', 'hash5');

INSERT INTO customer_profile (user_id, company_name)
VALUES (5, 'OmanTech');

-- Verify the results
SELECT * FROM users
WHERE user_id = 5;

SELECT * FROM customer_profile
WHERE user_id = 5;

-- Task 2
INSERT INTO ticket_category (category_name, parent_category_id)
VALUES ('Account', NULL);

INSERT INTO ticket_category (category_name, parent_category_id)
VALUES ('Password Reset', 4);

-- Verify the results
SELECT * FROM ticket_category;

-- Task 3
INSERT INTO ticket (ticket_number, requester_id, category_id, subject, description, channel)
VALUES
    ('T-102', 5, 5, 'Password reset issue', 'Unable to reset my password', 'WEB');

-- Verify the results
SELECT * FROM ticket
WHERE ticket_number = 'T-102';

-- Task 4
INSERT INTO ticket_assignment (ticket_id, agent_id, assigned_by, responsibility)
VALUES
    (102, 1, 1, 'Owner'),
    (102, 2, 1, 'Helper');

-- Verify the results
SELECT * FROM ticket_assignment
WHERE ticket_id = 102;

-- Task 5
INSERT INTO tag (tag_name)
VALUES ('follow-up');

INSERT INTO ticket_tag (ticket_id, tag_id, tagged_by)
VALUES
    (100, 4, 1),
    (102, 4, 1);

-- Verify the results
SELECT * FROM tag
WHERE tag_id = 4;

SELECT * FROM ticket_tag
WHERE tag_id = 4;

-- Task 6
INSERT INTO ticket_message (ticket_id, author_id, message_body, is_internal)
VALUES
    (102, 1, 'We will help you reset your password.', 0),
    (102, 2, 'Checking the password reset issue.', 1);

-- Verify the results
SELECT * FROM ticket_message
WHERE ticket_id = 102;

-- Task 7
INSERT INTO ticket_attachment (message_id, uploaded_by, file_name, file_path, file_type, file_size_bytes)
VALUES (3, 1, 'reset_guide.pdf', '/attachments/reset_guide.pdf', 'PDF', 2000);

-- Verify the results
SELECT * FROM ticket_attachment
WHERE message_id = 3;

-- Task 8
SELECT t.ticket_id, t.ticket_number, u.email,
       c.category_name, COUNT(a.agent_id) AS agent_count
FROM ticket t
JOIN users u ON t.requester_id = u.user_id
JOIN ticket_category c ON t.category_id = c.category_id
LEFT JOIN ticket_assignment a ON t.ticket_id = a.ticket_id
GROUP BY t.ticket_id, t.ticket_number, u.email, c.category_name
ORDER BY t.ticket_id;

-- Task 9
SELECT t.ticket_id, t.ticket_number,
       COUNT(tt.tag_id) AS tag_count
FROM ticket t
LEFT JOIN ticket_tag tt ON t.ticket_id = tt.ticket_id
GROUP BY t.ticket_id, t.ticket_number
ORDER BY t.ticket_id;

-- Task 10
SELECT message_id, ticket_id, author_id, message_body, is_internal, created_at
FROM ticket_message
WHERE ticket_id = 102
ORDER BY created_at ASC, message_id ASC;

-- Task 11
UPDATE ticket
SET closed_at = CURRENT_TIMESTAMP
WHERE status = 'CLOSED'
AND closed_at IS NULL;

-- Check affected rows
SELECT @@ROWCOUNT AS affected_rows;

-- Verify the results
SELECT ticket_id, status, closed_at
FROM ticket
WHERE status = 'CLOSED';

-- Task 12 - COMMIT
BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO ticket
        (ticket_number, requester_id, category_id, subject, description, channel)
    VALUES ('T-103', 5, 5, 'Login issue', 'Unable to log in', 'EMAIL');

    DECLARE @new_ticket_id INT = SCOPE_IDENTITY();

    INSERT INTO ticket_assignment (ticket_id, agent_id, assigned_by, responsibility)
    VALUES (@new_ticket_id, 2, 1, 'Owner');

    INSERT INTO tag (tag_name)
    VALUES ('login');

    DECLARE @new_tag_id INT = SCOPE_IDENTITY();

    INSERT INTO ticket_tag (ticket_id, tag_id, tagged_by)
    VALUES (@new_ticket_id, @new_tag_id, 1);

    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK;
    SELECT ERROR_MESSAGE() AS error_message;
END CATCH;

SELECT * FROM ticket WHERE ticket_id = 103;
SELECT * FROM ticket_assignment WHERE ticket_id = 103;
SELECT * FROM tag WHERE tag_id = 5;
SELECT * FROM ticket_tag WHERE ticket_id = 103;

-- Task 12 - ROLLBACK
BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO ticket_tag (ticket_id, tag_id, tagged_by)
    VALUES (103, 5, 1);
    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK;

    SELECT ERROR_MESSAGE() AS error_message;
END CATCH;

SELECT * FROM ticket_tag
WHERE ticket_id = 103;