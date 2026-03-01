
INSERT INTO users VALUES (1, 'Admin User', 'ADMIN');
INSERT INTO users VALUES (2, 'Project Manager', 'MANAGER');
INSERT INTO users VALUES (3, 'Finance Officer', 'FINANCE');

INSERT INTO projects VALUES (101, 'ERP Implementation', 500000, 'INITIATED', 2, SYSDATE);
INSERT INTO projects VALUES (102, 'Cloud Migration', 750000, 'IN_PROGRESS', 2, SYSDATE);

COMMIT;
