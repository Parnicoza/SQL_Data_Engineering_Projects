CREATE TEMP TABLE joburi AS
SELECT * FROM (VALUES ('Ana', 50), ('Bogdan', 100), ('Cristi', 150))
AS t(nume, salariu);

SELECT AVG(salariu) FROM joburi;

SELECT *
FROM joburi 
WHERE salariu > 100;

INSERT INTO joburi VALUES ('Diana', 500);

SELECT *
FROM joburi 
WHERE salariu > (
    SELECT AVG(salariu)
    FROM  joburi ) ;


SELECT *
FROM job_postings_fact
HAVING AVG(salary_year_avg )>AVG(salary_year_avg);