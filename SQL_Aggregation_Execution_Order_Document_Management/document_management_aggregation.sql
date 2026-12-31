USE document_management;

-- Task 1
SELECT COUNT(*) AS document_count
FROM document;

select * from document

-- Task 2
SELECT COUNT(*) AS document_count
FROM document
WHERE current_version_no > 0;

-- Task 3
SELECT COUNT(DISTINCT created_by) AS creator_count
FROM document;

-- Task 4
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count ASC, folder_id ASC;

-- Task 5
SELECT MIN(current_version_no) AS min_version, MAX(current_version_no) AS max_version
FROM document;

SELECT AVG(version_number * 1.0) AS average_version
FROM document_version;

SELECT document_id, AVG(version_number * 1.0) AS average_version
FROM document_version
GROUP BY document_id
ORDER BY document_id;

-- Task 6
SELECT document_id
FROM document_version
GROUP BY document_id
HAVING AVG(version_number * 1.0) > 1
ORDER BY document_id;

-- Task 7
SELECT document_id, COUNT(*) AS version_count
FROM document_version
WHERE version_number >= 2
GROUP BY document_id
ORDER BY document_id;

select * from document_version

-- Task 8
SELECT document_id, COUNT(*) AS version_count
FROM document_version
GROUP BY document_id
HAVING COUNT(*) > 1
ORDER BY document_id;

select * from document_version

-- Task 9
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id ASC;

SELECT * FROM document

-- Task 10 (A)
SELECT f.folder_name, d.title
FROM folder f
LEFT JOIN document d ON f.folder_id = d.folder_id
WHERE d.title LIKE 'A%'
ORDER BY f.folder_id;

-- Task 10 (B)
SELECT f.folder_name, d.title
FROM folder f
LEFT JOIN document d ON f.folder_id = d.folder_id
AND d.title LIKE 'A%'
ORDER BY f.folder_id;

SELECT folder_id, folder_name FROM folder;
SELECT document_id, folder_id, title FROM document;

-- Task 11
SELECT TOP 2 folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id ASC;
--check result
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id ASC;

-- Task 12
SELECT d.folder_id, COUNT(*) AS document_count
FROM document d
GROUP BY d.folder_id
HAVING COUNT(*) > 0
ORDER BY d.folder_id;