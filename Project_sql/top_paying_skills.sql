SELECT
skills_dim.skills AS Skill,
ROUND(AVG(salary_year_avg)) AS Salary
 FROM skills_job_dim
 INNER JOIN job_postings_fact ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_postings_fact.job_title_short = 'Data Analyst' AND salary_year_avg IS NOT NULL
GROUP BY Skill
ORDER BY Salary DESC
LIMIT 5