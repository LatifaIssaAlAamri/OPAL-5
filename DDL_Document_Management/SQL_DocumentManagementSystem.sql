CREATE DATABASE document_management;
SELECT DB_NAME() AS database_name;

CREATE TABLE role (
    role_id INT IDENTITY(1,1) PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department (
    department_id INT IDENTITY(1,1) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100),
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    role_id INT NOT NULL,
    department_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_role FOREIGN KEY (role_id)
        REFERENCES role(role_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_user_department FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);
CREATE TABLE user_group (
    group_id INT IDENTITY(1,1) PRIMARY KEY,
    group_name VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    description VARCHAR(255),
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_group_department FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE group_member (
    group_member_id INT IDENTITY(1,1) PRIMARY KEY,
    group_id INT NOT NULL,
    user_id INT NOT NULL,
    group_role VARCHAR(50) NOT NULL,
    joined_at DATE NOT NULL DEFAULT GETDATE(),
    is_active BIT NOT NULL DEFAULT 1,

    CONSTRAINT fk_group_member_group FOREIGN KEY (group_id)
        REFERENCES user_group(group_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_group_member_user FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT uq_group_member UNIQUE (group_id, user_id),

    CONSTRAINT ck_group_member_role
        CHECK (group_role IN ('ADMIN', 'MEMBER'))
);

CREATE TABLE folder (
    folder_id INT IDENTITY(1,1) PRIMARY KEY,
    department_id INT NOT NULL,
    parent_folder_id INT NULL,
    created_by INT NOT NULL,
    folder_name VARCHAR(150) NOT NULL,
    folder_path VARCHAR(500) NOT NULL,
    is_public BIT NOT NULL DEFAULT 0,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_folder_department FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_folder_parent FOREIGN KEY (parent_folder_id)
        REFERENCES folder(folder_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_folder_user FOREIGN KEY (created_by)
        REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT uq_folder_name UNIQUE (parent_folder_id, folder_name)
);

CREATE TABLE document (
    document_id INT IDENTITY(1,1) PRIMARY KEY,
    folder_id INT NOT NULL,
    created_by INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description VARCHAR(MAX), --stores long descriptions
    status VARCHAR(30) NOT NULL DEFAULT 'DRAFT',
    current_version_no INT NOT NULL DEFAULT 0, --starts at 0 until the first version is added
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_document_folder FOREIGN KEY (folder_id)
        REFERENCES folder(folder_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_document_user FOREIGN KEY (created_by)
        REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT ck_document_status
        CHECK (status IN ('DRAFT', 'PUBLISHED', 'ARCHIVED')),

    CONSTRAINT ck_document_version
        CHECK (current_version_no >= 0)
);

CREATE TABLE document_version (
    version_id INT IDENTITY(1,1) PRIMARY KEY,
    document_id INT NOT NULL,
    uploaded_by INT NOT NULL,
    version_number INT NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50) NOT NULL,
    file_size_bytes BIGINT NOT NULL,
    checksum VARCHAR(64) NOT NULL,
    change_note VARCHAR(MAX),
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_version_document FOREIGN KEY (document_id)
        REFERENCES document(document_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_version_user FOREIGN KEY (uploaded_by)
        REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT uq_document_version UNIQUE (document_id, version_number),
    CONSTRAINT ck_version_number CHECK (version_number > 0),
    CONSTRAINT ck_file_size CHECK (file_size_bytes >= 0)
);

CREATE TABLE document_share (
    share_id INT IDENTITY(1,1) PRIMARY KEY,
    document_id INT NOT NULL,
    user_id INT NOT NULL,
    permission_level VARCHAR(20) NOT NULL,
    shared_by INT NOT NULL,
    shared_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at DATETIME2 NULL,
    is_active BIT NOT NULL DEFAULT 1,

    CONSTRAINT fk_share_document FOREIGN KEY (document_id)
        REFERENCES document(document_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_share_user FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_share_shared_by FOREIGN KEY (shared_by)
        REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT uq_document_share UNIQUE (document_id, user_id),

    CONSTRAINT ck_permission_level
        CHECK (permission_level IN ('READ', 'WRITE'))
);

CREATE TABLE document_lock (
    lock_id INT IDENTITY(1,1) PRIMARY KEY,
    document_id INT NOT NULL UNIQUE,
    locked_by INT NOT NULL,
    locked_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at DATETIME2 NULL,
    reason VARCHAR(255),

    CONSTRAINT fk_lock_document FOREIGN KEY (document_id)
        REFERENCES document(document_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_lock_user FOREIGN KEY (locked_by)
        REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

SELECT * FROM document_lock;
