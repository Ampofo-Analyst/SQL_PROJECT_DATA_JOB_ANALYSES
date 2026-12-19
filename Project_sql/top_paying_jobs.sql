WITH topPayingDataAnalystJobs AS (
    SELECT
job_id AS id,
job_title AS title,
company_id AS companyId,
job_location AS location,
job_schedule_type AS jobType,
job_posted_date::Date AS DatePosted,
ROUND(AVG(salary_year_avg)) AS Salary
 FROM job_postings_fact
 WHERE job_title_short = 'Data Analyst' AND job_location='Anywhere' AND salary_year_avg IS NOT NULL
 GROUP BY job_id
 ORDER BY salary DESC
 LIMIT 10
)

SELECT
id,
title,
companyId,
company_dim.name,
location,
jobType,
DatePosted,
Salary FROM topPayingDataAnalystJobs
LEFT JOIN company_dim ON topPayingDataAnalystJobs.companyId = company_dim.company_id

