USE document_management;

-- Task 1 [INNER JOIN]
SELECT title, folder_id FROM document;
SELECT folder_id, folder_name FROM folder;

SELECT d.title AS document_title, f.folder_name
FROM document d
INNER JOIN folder f ON d.folder_id = f.folder_id
ORDER BY d.title;

-- Task 2 [Three-table JOIN]
SELECT * FROM document;
SELECT * FROM folder;
SELECT * FROM department;

SELECT d.title AS document_title, f.folder_name, dp.department_name
FROM document d
INNER JOIN folder f ON d.folder_id = f.folder_id
INNER JOIN department dp ON f.department_id = dp.department_id
ORDER BY d.title;

-- Task 3 [LEFT JOIN]
SELECT * FROM folder;
SELECT title, folder_id FROM document;

SELECT f.folder_name, d.title AS document_title
FROM folder f
LEFT JOIN document d ON f.folder_id = d.folder_id
ORDER BY f.folder_name, d.title;

-- Task 4 [LEFT JOIN]
SELECT folder_id FROM document;
SELECT folder_id, folder_name FROM folder;

SELECT f.folder_id, f.folder_name
FROM folder f
LEFT JOIN document d ON f.folder_id = d.folder_id
WHERE d.document_id IS NULL
ORDER BY f.folder_id;

-- Task 5 [RIGHT JOIN]
SELECT user_id, email FROM users;
SELECT * FROM document_share;

SELECT u.email AS user_email, s.permission_level
FROM document_share s
RIGHT JOIN users u ON s.user_id = u.user_id
ORDER BY u.email, s.document_id;

-- Task 6 [FULL OUTER JOIN]
SELECT f.folder_name, d.title AS document_title
FROM folder f
FULL OUTER JOIN document d ON f.folder_id = d.folder_id
ORDER BY f.folder_name, d.title;

-- Task 7 [CROSS JOIN]
SELECT COUNT(*) AS role_count FROM role;
SELECT COUNT(*) AS department_count FROM department;

SELECT r.role_name, dp.department_name
FROM role r
CROSS JOIN department dp
ORDER BY r.role_name, dp.department_name;

-- Task 8 [SELF JOIN]
SELECT folder_id, folder_name, parent_folder_id
FROM folder;

SELECT f.folder_name AS child_folder, p.folder_name AS parent_folder
FROM folder f
INNER JOIN folder p ON f.parent_folder_id = p.folder_id
ORDER BY f.folder_name;

-- Task 9 [Many-to-many JOIN]
SELECT * FROM group_member;
SELECT * FROM user_group;
SELECT user_id, email FROM users;

SELECT g.group_name, u.email AS member_email, m.group_role
FROM group_member m
INNER JOIN user_group g ON m.group_id = g.group_id
INNER JOIN users u ON m.user_id = u.user_id
ORDER BY g.group_name, u.email;

-- Task 10 [Four-table JOIN]
SELECT * FROM document_version;
SELECT document_id, title FROM document;
SELECT user_id, email, department_id FROM users;
SELECT * FROM department;

SELECT d.title AS document_title, v.version_number, u.email AS uploader_email, dp.department_name
FROM document_version v
INNER JOIN document d ON v.document_id = d.document_id
INNER JOIN users u ON v.uploaded_by = u.user_id
INNER JOIN department dp ON u.department_id = dp.department_id
ORDER BY d.title, v.version_number;

-- Task 11 [LEFT JOIN]
SELECT * FROM document_share;
SELECT * FROM document_lock;
SELECT user_id, email FROM users;

SELECT d.title AS document_title, u1.email AS share_recipient_email, u2.email AS lock_holder_email
FROM document d
LEFT JOIN document_share s ON d.document_id = s.document_id
LEFT JOIN users u1 ON s.user_id = u1.user_id
LEFT JOIN document_lock l ON d.document_id = l.document_id
LEFT JOIN users u2 ON l.locked_by = u2.user_id
ORDER BY d.title, u1.email;

-- Task 12 [LEFT JOIN]
SELECT document_id, user_id, permission_level, is_active, expires_at
FROM document_share;

SELECT d.title AS document_title, u.email AS recipient_email, s.permission_level
FROM document d
LEFT JOIN document_share s ON d.document_id = s.document_id
AND s.is_active = 1
AND (s.expires_at IS NULL OR s.expires_at > CURRENT_TIMESTAMP)
LEFT JOIN users u ON s.user_id = u.user_id
ORDER BY d.title, u.email;