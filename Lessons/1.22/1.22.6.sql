CREATE TEMPORARY TABLE  top_hiring_companies_temp AS
SELECT 
     cd.company_id,
     name          AS company_name, 
     COUNT(job_id) AS posting_count ,
FROM data_jobs.job_postings_fact as jpf
INNER JOIN data_jobs.company_dim  as cd
ON jpf.company_id = cd.company_id
GROUP BY cd.company_id, name
HAVING postings_count > 10;

SELECT * 
FROM top_hiring_companies_temp ;