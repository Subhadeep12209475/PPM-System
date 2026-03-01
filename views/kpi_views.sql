
CREATE OR REPLACE VIEW project_kpi_view AS
SELECT
    status,
    COUNT(*) AS total_projects,
    SUM(budget) AS total_budget
FROM projects
GROUP BY status;
