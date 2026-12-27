CREATE DATABASE help_desk;
USE help_desk;

--1
CREATE TABLE role (
    role_id INT IDENTITY(1,1) PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    description VARCHAR(255) NULL,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_role_role_name UNIQUE (role_name)
);

--2
CREATE TABLE department (
    department_id INT IDENTITY(1,1) PRIMARY KEY,  
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NULL,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_department_department_name UNIQUE (department_name)
);
--3
CREATE TABLE [user] (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    role_id INT NOT NULL,
    department_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NULL,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_user_email UNIQUE (email),

    CONSTRAINT fk_user_role FOREIGN KEY (role_id)
        REFERENCES role(role_id)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,

    CONSTRAINT fk_user_department FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);

--4
CREATE TABLE team (
    team_id INT IDENTITY(1,1) PRIMARY KEY,
    department_id INT NOT NULL,
    team_name VARCHAR(100) NOT NULL,
    description VARCHAR(255) NULL,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_team_team_name UNIQUE (team_name),

    CONSTRAINT fk_team_department FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
--5
CREATE TABLE team_member (
    team_member_id INT IDENTITY(1,1) PRIMARY KEY,
    team_id INT NOT NULL,
    user_id INT NOT NULL,
    team_role VARCHAR(50) NOT NULL,
    joined_at DATE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BIT NOT NULL DEFAULT 1,

    CONSTRAINT uq_team_member_team_id_user_id UNIQUE (team_id, user_id),

    CONSTRAINT fk_team_member_team FOREIGN KEY (team_id)
        REFERENCES team(team_id)
        ON DELETE CASCADE
        ON UPDATE NO ACTION,

    CONSTRAINT fk_team_member_user FOREIGN KEY (user_id)
        REFERENCES [user](user_id)
        ON DELETE CASCADE
        ON UPDATE NO ACTION
);
--6
CREATE TABLE asset (
    asset_id INT IDENTITY(1,1) PRIMARY KEY,
    asset_tag VARCHAR(50) NOT NULL,
    asset_type VARCHAR(50) NOT NULL,
    serial_number VARCHAR(100) NULL,
    model VARCHAR(100) NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Available',
    assigned_to INT NULL,
    purchased_at DATE NULL,

    CONSTRAINT uq_asset_asset_tag UNIQUE (asset_tag),

    CONSTRAINT ck_asset_status
        CHECK (status IN ('Available', 'Assigned', 'Maintenance', 'Retired')),

    CONSTRAINT fk_asset_user FOREIGN KEY (assigned_to)
        REFERENCES [user](user_id)
        ON DELETE SET NULL
        ON UPDATE NO ACTION
);
--7
CREATE TABLE ticket (
    ticket_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_number VARCHAR(30) NOT NULL,
    requester_id INT NOT NULL,
    team_id INT NOT NULL,
    asset_id INT NULL,
    title VARCHAR(200) NOT NULL,
    description VARCHAR(MAX) NOT NULL,
    category VARCHAR(50) NOT NULL,
    priority VARCHAR(20) NOT NULL DEFAULT 'Medium',
    status VARCHAR(30) NOT NULL DEFAULT 'Open',
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at DATETIME2 NULL,

    CONSTRAINT uq_ticket_ticket_number UNIQUE (ticket_number),

    CONSTRAINT ck_ticket_priority
        CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),

    CONSTRAINT ck_ticket_status
        CHECK (status IN ('Open', 'In Progress', 'Resolved', 'Closed')),

    CONSTRAINT ck_ticket_closed_at
        CHECK (status <> 'Closed' OR closed_at IS NOT NULL),

    CONSTRAINT fk_ticket_user FOREIGN KEY (requester_id)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_team FOREIGN KEY (team_id)
        REFERENCES team(team_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_asset FOREIGN KEY (asset_id)
        REFERENCES asset(asset_id)
        ON DELETE SET NULL ON UPDATE NO ACTION
);
--8
CREATE TABLE ticket_sla (
    sla_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    target_response_min INT NOT NULL,
    target_resolution_min INT NOT NULL,
    first_response_at DATETIME2 NULL,
    resolved_at DATETIME2 NULL,
    breached BIT NOT NULL DEFAULT 0,

    CONSTRAINT uq_ticket_sla_ticket_id UNIQUE (ticket_id),

    CONSTRAINT ck_ticket_sla_target_response_min CHECK (target_response_min > 0),
    CONSTRAINT ck_ticket_sla_target_resolution_min CHECK (target_resolution_min > 0),

    CONSTRAINT fk_ticket_sla_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket(ticket_id)
        ON DELETE CASCADE
        ON UPDATE NO ACTION
);
--9
CREATE TABLE ticket_assignment (
    assignment_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    technician_id INT NOT NULL,
    assigned_by INT NOT NULL,
    assigned_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    responsibility VARCHAR(50) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Assigned',

    CONSTRAINT uq_ticket_assignment_ticket_id_technician_id UNIQUE (ticket_id, technician_id),

    CONSTRAINT ck_ticket_assignment_status
        CHECK (status IN ('Assigned', 'In Progress', 'Completed')),

    CONSTRAINT fk_ticket_assignment_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket(ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_assignment_technician FOREIGN KEY (technician_id)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_assignment_assigned_by FOREIGN KEY (assigned_by)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);
--10
CREATE TABLE ticket_comment (
    comment_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    user_id INT NOT NULL,
    content VARCHAR(MAX) NOT NULL,
    is_internal BIT NOT NULL DEFAULT 0,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ticket_comment_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket(ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_comment_user FOREIGN KEY (user_id)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);


ALTER TABLE ticket_sla
ADD CONSTRAINT ck_ticket_sla_target_times
CHECK (target_resolution_min >= target_response_min);

/*
DROP TABLE IF EXISTS ticket_comment;
DROP TABLE IF EXISTS ticket_assignment;
DROP TABLE IF EXISTS ticket_sla;
DROP TABLE IF EXISTS ticket;
DROP TABLE IF EXISTS asset;
DROP TABLE IF EXISTS team_member;
DROP TABLE IF EXISTS team;
DROP TABLE IF EXISTS [user];
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS role;
*/


