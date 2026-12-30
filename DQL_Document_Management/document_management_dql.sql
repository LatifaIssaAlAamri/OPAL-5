USE document_management;

-- Task 1
SELECT * FROM users;

-- Task 2
SELECT folder_name AS folder_name
FROM folder
ORDER BY folder_name ASC;

-- Task 3
SELECT * FROM folder
WHERE parent_folder_id IS NULL;

-- Task 4
SELECT * FROM folder
WHERE department_id = 1;

-- Task 5
SELECT * FROM document
WHERE created_by = 2
ORDER BY title ASC;

-- Task 6
SELECT * FROM document
WHERE current_version_no > 0;

-- Task 7
SELECT * FROM document
WHERE title LIKE 'A%';

-- Task 8
SELECT * FROM document
WHERE title LIKE '%o%';

-- Task 9
SELECT * FROM users
WHERE first_name LIKE '%n';

-- Task 10
SELECT * FROM document_share
WHERE permission_level = 'READ'
ORDER BY document_id ASC;

-- Task 11
SELECT TOP 2 *
FROM document
ORDER BY current_version_no DESC, document_id ASC;

-- Task 12
SELECT TOP 1 *
FROM document_version
WHERE document_id = 200
ORDER BY version_number DESC;