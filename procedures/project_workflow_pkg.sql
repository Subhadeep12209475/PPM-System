
CREATE OR REPLACE PACKAGE project_workflow_pkg AS
    PROCEDURE update_status(p_project_id NUMBER, p_new_status VARCHAR2);
END project_workflow_pkg;
/

CREATE OR REPLACE PACKAGE BODY project_workflow_pkg AS

    PROCEDURE update_status(p_project_id NUMBER, p_new_status VARCHAR2) IS
        v_old_status VARCHAR2(50);
    BEGIN
        SELECT status INTO v_old_status
        FROM projects
        WHERE project_id = p_project_id;

        UPDATE projects
        SET status = p_new_status
        WHERE project_id = p_project_id;

        INSERT INTO project_audit
        VALUES (project_audit_seq.NEXTVAL, p_project_id, v_old_status, p_new_status, SYSDATE);

        COMMIT;
    END;

END project_workflow_pkg;
/
