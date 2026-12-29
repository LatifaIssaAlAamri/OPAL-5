USE help_desk;
--1
INSERT INTO role (role_name)
VALUES ('Admin'), ('Manager'), ('Technician'), ('Requester');

INSERT INTO department (department_name)
VALUES ('IT'), ('Finance'), ('HR');

SELECT * FROM role;
SELECT * FROM department;
--2
INSERT INTO [user]
    (role_id, department_id, first_name, last_name, email, password_hash)
VALUES
    (2, 1, 'Reem', 'Al Hinai', 'reem@example.com', 'hash1'),
    (3, 1, 'Ali', 'Al Balushi', 'Ali@example.com', 'hash2'),
    (4, 2, 'Latifa', 'Al Aamri', 'latifa@example.com', 'hash3');

SELECT * FROM [user];
--3
SET IDENTITY_INSERT team ON;

INSERT INTO team (team_id, department_id, team_name)
VALUES
    (10, 1, 'Network'),
    (11, 1, 'Applications');

SET IDENTITY_INSERT team OFF;

SELECT * FROM team;
--4
INSERT INTO team_member (team_id, user_id, team_role)
VALUES
    (10, 2, 'Lead'),
    (11, 1, 'Member');

SELECT * FROM team_member;
--5
SET IDENTITY_INSERT asset ON;

INSERT INTO asset (asset_id, asset_tag, asset_type, status, assigned_to)
VALUES
    (200, 'LAP-01', 'Laptop', 'Assigned', 3),
    (201, 'MON-02', 'Monitor', 'Available', NULL);

SET IDENTITY_INSERT asset OFF;

SELECT * FROM asset;
--6
SET IDENTITY_INSERT ticket ON;

INSERT INTO ticket
    (ticket_id, ticket_number, requester_id, team_id, asset_id,
     title, description, category, priority, status, closed_at)
VALUES
    (300, 'INC-100', 3, 10, 200,
     'Laptop issue', 'Laptop is not working', 'Hardware',
     'High', 'Open', NULL),

    (301, 'REQ-101', 1, 11, NULL,
     'Software request', 'Install software', 'Software',
     'Low', 'Closed', CURRENT_TIMESTAMP);

SET IDENTITY_INSERT ticket OFF;
SELECT * FROM ticket;

--7
SET IDENTITY_INSERT ticket_sla ON;

INSERT INTO ticket_sla
    (sla_id, ticket_id, target_response_min, target_resolution_min, breached)
VALUES
    (400, 300, 60, 480, 0),
    (401, 301, 60, 480, 0);

SET IDENTITY_INSERT ticket_sla OFF;

SELECT * FROM ticket_sla;

--8
INSERT INTO ticket_assignment
    (ticket_id, technician_id, assigned_by, responsibility)
VALUES
    (300, 2, 1, 'Owner'),
    (301, 2, 1, 'Helper');

SELECT * FROM ticket_assignment;

--9
INSERT INTO ticket_comment (ticket_id, user_id, content, is_internal)
VALUES
    (300, 2, 'Checking the laptop issue', 1),
    (300, 3, 'Please fix the laptop', 0);

SELECT * FROM ticket_comment;

-- Task 1
INSERT INTO department (department_name)
VALUES ('Operations');

INSERT INTO team (department_id, team_name)
VALUES (4, 'Technical Support');

INSERT INTO [user]
    (role_id, department_id, first_name, last_name, email, password_hash)
VALUES
    (3, 4, 'Khalid', 'Al Rashdi', 'khalid@example.com', 'hash4');

INSERT INTO team_member (team_id, user_id, team_role)
VALUES (12, 4, 'Member');
--Verify the results
SELECT * FROM department;
SELECT * FROM team;
SELECT * FROM [user];
SELECT * FROM team_member;

-- Task 2
INSERT INTO asset (asset_tag, asset_type, status, assigned_to)
VALUES ('PRN-03', 'Printer', 'Assigned', 3);

INSERT INTO ticket (ticket_number, requester_id, team_id, asset_id, title, description, category, priority)
VALUES ('INC-102', 3, 12, 202,'Printer issue', 'Printer is not working', 'Hardware', 'High');

INSERT INTO ticket_sla (ticket_id, target_response_min, target_resolution_min)
VALUES (302, 60, 480);

--Verify the results
SELECT * FROM asset;
SELECT * FROM ticket;
SELECT * FROM ticket_sla;

-- Task 3
INSERT INTO ticket (ticket_number, requester_id, team_id, asset_id, title, description, category)
VALUES ('INC-103', 3, 11, NULL, 'Email issue', 'Unable to access email', 'Software');

INSERT INTO ticket_sla (ticket_id, target_response_min, target_resolution_min)
VALUES (303, 60, 480);
--Verify the results
SELECT * FROM ticket;
SELECT * FROM ticket_sla;

-- Task 4
INSERT INTO ticket_assignment (ticket_id, technician_id, assigned_by, responsibility)
VALUES
    (302, 2, 1, 'Owner'),
    (302, 4, 1, 'Helper');
--Verify the results
SELECT * FROM ticket_assignment
WHERE ticket_id = 302;

-- Task 5
INSERT INTO ticket_comment
    (ticket_id, user_id, content, is_internal)
VALUES
    (302, 2, 'Checking the issue.', 1),
    (302, 2, 'We are working on your ticket.', 0);

-- Verify the results
SELECT * FROM ticket_comment
WHERE ticket_id = 302;

-- Task 6
SELECT t.ticket_id, t.title, t.priority, t.status, u.first_name, u.last_name, tm.team_name
FROM ticket t
JOIN [user] u ON t.requester_id = u.user_id
JOIN team tm ON t.team_id = tm.team_id
WHERE t.status = 'Open' AND t.priority = 'High'
ORDER BY t.ticket_id;

-- Task 7
SELECT ticket_id, COUNT(*) AS comment_count
FROM ticket_comment
GROUP BY ticket_id
ORDER BY ticket_id;

-- Task 8
SELECT a.asset_id, a.asset_tag, a.asset_type
FROM asset a
LEFT JOIN ticket t ON a.asset_id = t.asset_id
WHERE t.ticket_id IS NULL;

-- Task 9
SELECT u.user_id, u.first_name, u.last_name, COUNT(ta.ticket_id) AS ticket_count
FROM [user] u
JOIN role r ON u.role_id = r.role_id
LEFT JOIN ticket_assignment ta ON u.user_id = ta.technician_id
WHERE r.role_name = 'Technician'
GROUP BY u.user_id, u.first_name, u.last_name
ORDER BY u.user_id;

-- Task 10
UPDATE ticket
SET status = 'In Progress',
    updated_at = CURRENT_TIMESTAMP
WHERE ticket_id = 300;

UPDATE ticket_sla
SET first_response_at = CURRENT_TIMESTAMP
WHERE ticket_id = 300;

-- Verify the results
SELECT * FROM ticket
WHERE ticket_id = 300;

SELECT * FROM ticket_sla
WHERE ticket_id = 300;

-- Task 11
DELETE FROM ticket_comment
WHERE ticket_id = 301;

DELETE FROM ticket_assignment
WHERE ticket_id = 301;

DELETE FROM ticket_sla
WHERE ticket_id = 301;

DELETE FROM ticket
WHERE ticket_id = 301;

-- Verify the results
SELECT * FROM ticket
WHERE ticket_id = 301;



-- Task 12 - COMMIT
BEGIN TRANSACTION;

INSERT INTO ticket (ticket_number, requester_id, team_id, title, description, category)
VALUES ('INC-104', 3, 12, 'Network issue', 'No internet connection', 'Network');

INSERT INTO ticket_sla (ticket_id, target_response_min, target_resolution_min)
VALUES (304, 60, 480);

INSERT INTO ticket_assignment (ticket_id, technician_id, assigned_by, responsibility)
VALUES (304, 2, 1, 'Owner');

COMMIT;

SELECT * FROM ticket WHERE ticket_id = 304;
SELECT * FROM ticket_sla WHERE ticket_id = 304;
SELECT * FROM ticket_assignment WHERE ticket_id = 304;

-- Task 12 - ROLLBACK
BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO ticket_assignment (ticket_id, technician_id, assigned_by, responsibility)
    VALUES (304, 2, 1, 'Owner');
    COMMIT;
END TRY
BEGIN CATCH
    ROLLBACK;
    SELECT ERROR_MESSAGE() AS error_message;
END CATCH;
--Verify the results:
SELECT * FROM ticket_assignment
WHERE ticket_id = 304;



------------------------------------------------------------------
SELECT * FROM [user]

DELETE FROM [user]
WHERE user_id = 4;
