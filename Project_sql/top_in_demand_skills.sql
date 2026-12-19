SELECT
skills_dim.skills AS Skill,
Count(skills_job_dim.job_id) AS InDemandCounts
 FROM skills_job_dim
 INNER JOIN job_postings_fact ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_postings_fact.job_title_short = 'Data Analyst' 
GROUP BY Skill
ORDER BY InDemandCounts DESC
LIMIT 5