CREATE DATABASE support_ticket;
USE support_ticket;

CREATE TABLE role (
    role_id INT IDENTITY(1,1) PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    role_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_role FOREIGN KEY (role_id)
        REFERENCES role(role_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE customer_profile (
    profile_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    company_name VARCHAR(150),
    country VARCHAR(80),
    preferred_language VARCHAR(30),
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_profile_user FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE ON UPDATE NO ACTION
);

CREATE TABLE ticket_category (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255),
    parent_category_id INT NULL,
    is_active BIT NOT NULL DEFAULT 1,

    CONSTRAINT fk_category_parent FOREIGN KEY (parent_category_id)
        REFERENCES ticket_category(category_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ticket (
    ticket_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_number VARCHAR(30) NOT NULL UNIQUE,
    requester_id INT NOT NULL,
    category_id INT NOT NULL,
    subject VARCHAR(150) NOT NULL,
    description VARCHAR(MAX) NOT NULL,
    channel VARCHAR(30) NOT NULL,
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    status VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at DATETIME2 NULL,

    CONSTRAINT fk_ticket_user FOREIGN KEY (requester_id)
        REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_category FOREIGN KEY (category_id)
        REFERENCES ticket_category(category_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT ck_ticket_channel
        CHECK (channel IN ('EMAIL', 'PHONE', 'WEB')),

    CONSTRAINT ck_ticket_priority
        CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'URGENT')),

    CONSTRAINT ck_ticket_status
        CHECK (status IN ('OPEN', 'IN_PROGRESS', 'CLOSED'))
);

CREATE TABLE ticket_assignment (
    assignment_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    agent_id INT NOT NULL,
    assigned_by INT NOT NULL,
    assigned_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    responsibility VARCHAR(50) NOT NULL,
    is_active BIT NOT NULL DEFAULT 1,

    FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    FOREIGN KEY (agent_id) REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    FOREIGN KEY (assigned_by) REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    UNIQUE (ticket_id, agent_id)
);

CREATE TABLE tag (
    tag_id INT IDENTITY(1,1) PRIMARY KEY,
    tag_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ticket_tag (
    ticket_tag_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    tag_id INT NOT NULL,
    tagged_by INT NOT NULL,
    tagged_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    FOREIGN KEY (tag_id) REFERENCES tag(tag_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    FOREIGN KEY (tagged_by) REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    UNIQUE (ticket_id, tag_id)
);

CREATE TABLE ticket_message (
    message_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    author_id INT NOT NULL,
    message_body VARCHAR(MAX) NOT NULL,
    is_internal BIT NOT NULL DEFAULT 0,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    FOREIGN KEY (author_id) REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ticket_attachment (
    attachment_id INT IDENTITY(1,1) PRIMARY KEY,
    message_id INT NOT NULL,
    uploaded_by INT NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50) NOT NULL,
    file_size_bytes BIGINT NOT NULL CHECK (file_size_bytes >= 0),
    uploaded_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (message_id) REFERENCES ticket_message(message_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    FOREIGN KEY (uploaded_by) REFERENCES users(user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

SELECT * FROM ticket_attachment;

ALTER TABLE ticket
ADD CONSTRAINT ck_ticket_closed_at
CHECK (status <> 'CLOSED' OR closed_at IS NOT NULL);

