
CREATE TABLE users (
    user_id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    role VARCHAR2(50) CHECK (role IN ('ADMIN', 'MANAGER', 'FINANCE', 'EMPLOYEE'))
);

CREATE TABLE projects (
    project_id NUMBER PRIMARY KEY,
    project_name VARCHAR2(200),
    budget NUMBER,
    status VARCHAR2(50),
    manager_id NUMBER,
    created_date DATE DEFAULT SYSDATE,
    FOREIGN KEY (manager_id) REFERENCES users(user_id)
);

CREATE TABLE project_audit (
    audit_id NUMBER PRIMARY KEY,
    project_id NUMBER,
    old_status VARCHAR2(50),
    new_status VARCHAR2(50),
    change_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE SEQUENCE project_audit_seq START WITH 1 INCREMENT BY 1;
