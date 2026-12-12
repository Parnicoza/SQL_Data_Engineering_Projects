CREATE VIEW staging.priority_jobs_flat_view AS
SELECT 
     jpf.*
FROM staging.job_postings_flat AS jpf
JOIN staging.priority_roles AS r
    ON jpf.job_title_short = r.role_name
WHERE r.priority_lvl = 1;

   