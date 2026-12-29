USE document_management;

-- 1
INSERT INTO role (role_name)
VALUES ('Admin'), ('Manager'), ('Viewer');

INSERT INTO department (department_name)
VALUES ('Finance'), ('IT');

-- Verify the results
SELECT * FROM role;
SELECT * FROM department;

-- 3
INSERT INTO users
    (role_id, department_id, first_name, last_name, email, password_hash)
VALUES
    (1, 2, 'Reem', 'Al Hinai', 'reem@example.com', 'hash1'),
    (2, 1, 'Ali', 'Al Balushi', 'ali@example.com', 'hash2'),
    (3, 1, 'Latifa', 'Al Aamri', 'latifa@example.com', 'hash3');

-- Verify the results
SELECT * FROM users;

-- 4
SET IDENTITY_INSERT user_group ON;
INSERT INTO user_group (group_id, group_name, department_id)
VALUES
    (10, 'Finance', 1),
    (11, 'Auditors', 1);

SET IDENTITY_INSERT user_group OFF;
-- Verify the results
SELECT * FROM user_group;

-- 5
INSERT INTO group_member (group_id, user_id, group_role)
VALUES
    (10, 2, 'ADMIN'),
    (11, 3, 'MEMBER');

-- Verify the results
SELECT * FROM group_member;

-- 6
SET IDENTITY_INSERT folder ON;
INSERT INTO folder
    (folder_id, department_id, parent_folder_id, created_by, folder_name, folder_path)
VALUES
    (100, 1, NULL, 2, 'Reports', '/Reports'),
    (101, 1, 100, 2, '2026', '/Reports/2026'),
    (102, 2, NULL, 1, 'Policies', '/Policies');
SET IDENTITY_INSERT folder OFF;
-- Verify the results
SELECT * FROM folder;

-- 7
SET IDENTITY_INSERT document ON;
INSERT INTO document
    (document_id, folder_id, created_by, title, current_version_no)
VALUES
    (200, 101, 2, 'Annual Report', 2),
    (201, 102, 1, 'IT Policy', 1);
SET IDENTITY_INSERT document OFF;
-- Verify the results
SELECT * FROM document;

-- 8
SET IDENTITY_INSERT document_version ON;
INSERT INTO document_version
    (version_id, document_id, uploaded_by, version_number,
     file_name, file_path, file_type, file_size_bytes, checksum)
VALUES
    (300, 200, 2, 1, 'report_v1.pdf', '/Reports/2026/report_v1.pdf',
     'PDF', 1000, 'abc'),
    (301, 200, 2, 2, 'report_v2.pdf', '/Reports/2026/report_v2.pdf',
     'PDF', 1500, 'def'),
    (302, 201, 1, 1, 'policy_v1.pdf', '/Policies/policy_v1.pdf',
     'PDF', 2000, 'ghi');
SET IDENTITY_INSERT document_version OFF;
-- Verify the results
SELECT * FROM document_version;

-- 9
INSERT INTO document_share
    (document_id, user_id, permission_level, shared_by)
VALUES
    (200, 3, 'READ', 2),
    (201, 2, 'WRITE', 1);

-- Verify the results
SELECT * FROM document_share;

-- 10
SET IDENTITY_INSERT document_lock ON;
INSERT INTO document_lock
    (lock_id, document_id, locked_by, expires_at)
VALUES
    (400, 201, 2, NULL);
SET IDENTITY_INSERT document_lock OFF;
-- Verify the results
SELECT * FROM document_lock;

-- Task 1
INSERT INTO department (department_name)
VALUES ('HR');

INSERT INTO users (role_id, department_id, first_name, last_name, email, password_hash)
VALUES (2, 3, 'Khalid', 'Al Rashdi', 'khalid@example.com', 'hash4');

INSERT INTO user_group (group_name, department_id)
VALUES ('HR Team', 3);

INSERT INTO group_member (group_id, user_id, group_role)
VALUES (12, 4, 'ADMIN');

-- Verify the results
SELECT * FROM department;
SELECT * FROM users;
SELECT * FROM user_group;
SELECT * FROM group_member;

-- Task 2
INSERT INTO folder (department_id, parent_folder_id, created_by, folder_name, folder_path)
VALUES (3, NULL, 4, 'HR', '/HR');

INSERT INTO folder (department_id, parent_folder_id, created_by, folder_name, folder_path)
VALUES (3, 103, 4, 'Employees', '/HR/Employees');

-- Verify the results
SELECT * FROM folder;

-- Task 3
INSERT INTO document (folder_id, created_by, title)
VALUES (104, 4, 'Employee Handbook');

-- Verify the results
SELECT * FROM document;

-- Task 4
INSERT INTO document_version
    (document_id, uploaded_by, version_number, file_name, file_path, file_type, file_size_bytes, checksum)
VALUES
    (202, 4, 1, 'handbook_v1.pdf', '/HR/Employees/handbook_v1.pdf', 'PDF', 1000, 'jkl'),
    (202, 4, 2, 'handbook_v2.pdf', '/HR/Employees/handbook_v2.pdf', 'PDF', 1500, 'mno');

-- Update the current version
UPDATE document
SET current_version_no = 2, updated_at = CURRENT_TIMESTAMP
WHERE document_id = 202;

-- Verify the results
SELECT * FROM document_version
WHERE document_id = 202;

SELECT * FROM document
WHERE document_id = 202;

-- Task 5
INSERT INTO document_share
    (document_id, user_id, permission_level, shared_by)
VALUES
    (202, 2, 'WRITE', 4),
    (202, 3, 'READ', 4);

-- Verify the results
SELECT * FROM document_share
WHERE document_id = 202;

-- Task 6
INSERT INTO document_lock (document_id, locked_by, reason)
VALUES (202, 4, 'Updating the employee handbook');

-- Verify the results
SELECT * FROM document_lock
WHERE document_id = 202;

-- Task 7
SELECT f.folder_id, f.folder_name,
       p.folder_name AS parent_folder,
       f.folder_path
FROM folder f
LEFT JOIN folder p ON f.parent_folder_id = p.folder_id
ORDER BY f.folder_id;

-- Task 8
SELECT d.document_id, d.title, f.folder_name, COUNT(v.version_id) AS version_count
FROM document d
JOIN folder f ON d.folder_id = f.folder_id
LEFT JOIN document_version v ON d.document_id = v.document_id
GROUP BY d.document_id, d.title, f.folder_name
ORDER BY d.document_id;

-- Task 9
SELECT d.title, v.document_id, v.version_number, v.file_name
FROM document_version v
JOIN document d ON v.document_id = d.document_id
WHERE v.version_number = (
    SELECT MAX(version_number)
    FROM document_version
    WHERE document_id = v.document_id
)
ORDER BY v.document_id;

-- Task 10
SELECT d.document_id, d.title, u.first_name, s.permission_level
FROM document_share s
JOIN document d ON s.document_id = d.document_id
JOIN users u ON s.user_id = u.user_id
WHERE s.user_id = 3
AND s.is_active = 1
AND (s.expires_at IS NULL OR s.expires_at > CURRENT_TIMESTAMP)
ORDER BY d.document_id;

-- Task 11
SELECT d.document_id, d.title, u.first_name, u.last_name, l.locked_at, l.reason
FROM document_lock l
JOIN document d ON l.document_id = d.document_id
JOIN users u ON l.locked_by = u.user_id
WHERE l.expires_at IS NULL 
OR l.expires_at > CURRENT_TIMESTAMP
ORDER BY d.document_id;

-- Task 12 - COMMIT
BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO document (folder_id, created_by, title, current_version_no)
    VALUES (104, 4, 'Leave Policy', 1);
    DECLARE @new_document_id INT = SCOPE_IDENTITY();
    INSERT INTO document_version (document_id, uploaded_by, version_number, file_name, file_path, file_type, file_size_bytes, checksum)
    VALUES (@new_document_id, 4, 1, 'leave_v1.pdf', '/HR/Employees/leave_v1.pdf', 'PDF', 1000, 'pqr');

    INSERT INTO document_share (document_id, user_id, permission_level, shared_by)
    VALUES (@new_document_id, 3, 'READ', 4);

    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK;

    SELECT ERROR_MESSAGE() AS error_message;
END CATCH;
--Verify the results
SELECT * FROM document WHERE document_id = 203;
SELECT * FROM document_version WHERE document_id = 203;
SELECT * FROM document_share WHERE document_id = 203;

-- Task 12 - ROLLBACK
BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO document_version (document_id, uploaded_by, version_number, file_name, file_path, file_type, file_size_bytes, checksum)
    VALUES
        (203, 4, 1, 'leave_duplicate.pdf', '/HR/Employees/leave_duplicate.pdf', 'PDF', 1000, 'stu');
    COMMIT;
END TRY
BEGIN CATCH
    ROLLBACK;
    SELECT ERROR_MESSAGE() AS error_message;
END CATCH;
--Verify the results
SELECT * FROM document_version
WHERE document_id = 203;