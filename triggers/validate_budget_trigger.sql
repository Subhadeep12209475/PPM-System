
CREATE OR REPLACE TRIGGER validate_budget_trigger
BEFORE INSERT OR UPDATE ON projects
FOR EACH ROW
BEGIN
    IF :NEW.budget <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Budget must be greater than zero');
    END IF;
END;
/
