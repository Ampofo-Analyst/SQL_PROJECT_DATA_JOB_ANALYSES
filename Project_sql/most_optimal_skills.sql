SELECT
skills_dim.skills AS Skill,
Count(job_postings_fact.job_id) AS InDemandCounts,
ROUND(AVG(job_postings_fact.salary_year_avg)) AS SalaryPaid
FROM skills_job_dim
INNER JOIN job_postings_fact ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
job_postings_fact.job_title_short = 'Data Analyst'
  AND 
  salary_year_avg IS NOT NULL
   AND job_work_from_home = TRUE
GROUP BY Skill
HAVING Count(job_postings_fact.job_id) >10
ORDER BY 
SalaryPaid DESC,
InDemandCounts DESC
LIMIT 25