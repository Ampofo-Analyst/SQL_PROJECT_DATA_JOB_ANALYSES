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
topPayingDataAnalystJobs.*,
company_dim.name AS CompanyName,
skills
 FROM topPayingDataAnalystJobs
 INNER JOIN skills_job_dim ON skills_job_dim.job_id = topPayingDataAnalystJobs.id
  INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
LEFT JOIN company_dim ON topPayingDataAnalystJobs.companyId = company_dim.company_id
ORDER BY Salary DESC

