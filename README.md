# Introduction
# 📊 Introduction

The data industry continues to grow as organizations increasingly depend on data to make informed decisions. This project analyzes the **2023 Data Job Market** to uncover trends in job opportunities, salaries, and in-demand technical skills.

The analysis focuses on identifying the **highest-paying data roles** 💰, the **most in-demand skills** 🔥, and the skills associated with higher salaries 📈. It also explores the optimal skills to learn by combining high market demand with high earning potential.

The goal is to provide actionable insights that help aspiring data professionals make informed career decisions and identify valuable skills for career growth.
# **Background of the Study**

The growing use of data in business decision-making has increased demand for data professionals across various industries. However, salaries, job opportunities, and required technical skills vary across roles.

This project analyses the **2023 Data Analyst Job Market Dataset** using SQL to identify the highest-paying roles, most in-demand skills, and technical skills associated with higher salaries.

The goal is to uncover insights that can help aspiring data professionals make informed career decisions by identifying skills that offer both **high demand and high earning potential**.
## 🛠️ Tools & Technologies Used

\- **Visual Studio Code (VS Code):** Used as the development environment to write, edit, and organise SQL queries for data analysis.

\- **PostgreSQL Database:** Used to store, manage, and query the 2023 job market dataset.

\- **ChatGPT:** Used as an AI assistant to support SQL query development, troubleshoot errors, and improve the interpretation of analytical findings.

\- **SQL (Structured Query Language):** Used to clean, manipulate, explore, and analyse job market data to identify salary trends, in-demand skills, and high-paying opportunities.

\- **Git & Github:**  Essential for version control and sharing my SQL scripts and analyses, ensuring collaboration and project tracking.

# The Analyses
### 1. Top Paying Data Analyst Jobs
```SQL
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
```
***SQL** code snippet for the Top_Paying_Data_Analyst jobs for 2023*
## **🔍 Key Insights – Top-Paying Data Analyst Jobs (2023)**

1\. **🥇 Data Analyst:** Highest salary of 650,000, ranking first among the 10 postings.

2\. **📊 Director of Analytics:** Earned 336,500, showing strong earning potential in analytics leadership.

3\. **💼 Associate Director – Data Insights:** Recorded 255,830, highlighting the value of senior data insights roles.

4\. **📢 Marketing Data Analyst:** Earned 232,423, showing that specialised analytics roles can pay well.

5\. **🌍 Hybrid/Remote Data Analyst:** Recorded 217,000, demonstrating competitive salaries for flexible work arrangements.

6\. **🏆 Principal Data Analyst (Remote):** Earned 205,000, showing strong compensation for experienced analysts.

7\. **📈 Director, Data Analyst – Hybrid:** Recorded 189,309, combining leadership responsibilities with flexible work.

8\. **🎯 Principal Data Analyst, AV Performance Analysis:** Earned 189,000, showing opportunities in specialised analytics.

9\. **💻 Principal Data Analyst:** Recorded 186,000, reflecting the value of advanced analytical experience.

10\. **📋 ERM Data Analyst:** Earned 184,000, completing the top 10.

### **💡 Overall Findings**

- Leadership and principal-level positions feature prominently.
- Specialised analytics roles offer competitive salaries.
- Remote and hybrid positions appear among the top-paying jobs.
- The highest salary (650,000) is significantly above the others.

![Top Paying Jobs](Assets\top_paying_data_jobs_2023_bar_chart.png)
***The Bar chart shows *top ten highest* paying data analyst roles for year 2023.***
### 2. Top Paying Data Analyst Skills
```SQL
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
```
## **🔍Key insights and breakdown**

- **SQL:** Appeared in all 8 job postings, making it the most requested skill.
- **Python:** Appeared in 7 postings, showing strong demand for programming and data analysis.
- **Tableau:** Appeared in 6 postings, highlighting the importance of data visualization.
- **R:** Appeared in 4 postings, showing demand for statistical computing and analysis.
- **Excel:** Appeared in 3 postings, demonstrating the continued importance of spreadsheet analysis.
- **Pandas:** Appeared in 3 postings, highlighting the use of Python libraries for data manipulation.
- **Snowflake:** Appeared in 3 postings, showing demand for cloud data warehousing.
- **Atlassian, Bitbucket and Confluence:** Each appeared in 2 postings, indicating the use of collaboration and development tools.

## **3. Additional findings**

- **Database skills:** SQL was the most consistently required technical skill.
- **Programming skills:** Python and R featured prominently in the job postings.
- **Visualization skills:** Tableau was highly requested, showing the importance of presenting analytical findings.
- **Cloud technologies:** Snowflake, AWS and Azure appeared in the dataset.
- **Microsoft tools:** Excel and Power BI were also represented.

## **4. Overall conclusion**

The analysis shows that **SQL, Python and Tableau** were the three most requested skills in the sampled 2023 job postings.

SQL stands out as the most important foundational skill, followed by Python for data analysis and Tableau for data visualization.

### **Skills to prioritise**

1. SQL
2. Python
3. Tableau
4. Excel
5. Power BI

Note: The analysis covers 8 unique job postings, not the entire 2023 job market. Skill frequency indicates employer demand within this sample. It does not establish that a skill causes higher salaries.
![Top Ten requested skills for data Jobs](Assets/top_data_analyst_skills_2023_bar_chart.png)
***The Bar chart shows *top ten Skills* requested for data jobs in year 2023.***

### 3. Top Five Highest Paying Skills For Data Analyst

```SQL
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
```
***SQL** code snippet for Top Five Highest Paying Skills For Data Analyst in 2023*

# **Top Five Paying Data Skills – 2023**

The dataset contains five data-related skills and their corresponding salary values in dollars annually. The analysis below ranks the skills from highest to lowest and highlights the key findings.

## **1. Salary breakdown**

| Rank | Data skill | Salary  |
| ---- | ---------- | ------- |
| 1    | SVN        | 400,000 |
| 2    | Solidity   | 179,000 |
| 3    | Couchbase  | 160,515 |
| 4    | DataRobot  | 155,486 |
| 5    | Golang     | 155,000 |

## **2. Key insights and breakdown**

- **SVN leads the ranking:** It records the highest salary of 400,000, making it the strongest-paying skill in this dataset.
- **Solidity comes second:** Its salary is 179,000, considerably lower than SVN.
- **Couchbase ranks third:** It records 160,515, showing strong earning potential.
- **DataRobot ranks fourth:** Its salary is 155,486, slightly higher than Golang.
- **Golang ranks fifth:** It records 155,000, making it the lowest among the five skills.

## **3. Important observations**

- SVN earns 221,000 more than Solidity.
- SVN's salary is approximately 2.2 times that of Solidity.
- The difference between Couchbase and DataRobot is only 5,029.
- DataRobot and Golang have almost identical salary values.
- SVN is a clear outlier because its salary is significantly higher than the other four skills.

## **4. Overall conclusion**

The analysis shows that SVN has the highest salary value among the five skills, followed by Solidity and Couchbase. The relatively small differences between Couchbase, DataRobot and Golang suggest that their salary values are quite competitive.

**Recommendation:** SVN stands out as the highest-paying skill in this dataset, but salary alone should not determine which skill to learn. Career opportunities and demand should also be considered.
### 4. Top Five In- Demand Skills For Data Analyst
```SQL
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
```
## **Top 5 in-demand data analyst skills**

The dataset ranks **SQL** as the most in-demand skill, followed by Excel, Python, Tableau and Power BI.

### **Key insights**

- **SQL – 92,628:** The most in-demand skill, with 25,597 more mentions than Excel.
- **Excel – 67,031:** Ranked second, making it another prominent skill in the dataset.
- **Python – 57,326:** Ranked third, with 9,705 fewer mentions than Excel.
- **Tableau – 46,554:** Ranked fourth and recorded more demand than Power BI.
- **Power BI – 39,468:** Ranked fifth, but still appeared nearly 40,000 times.
- **Overall:** SQL, Excel and Python occupy the top three positions. SQL recorded more than twice the demand count of Power BI.

![Top five skills](Assets/top_five_data_analyst_skills.png)
***The Bar chart shows *top five data analyst Skills* for data jobs in year 2023.***

### 5. Top Twenty-Five Most Optimal Skills For Data Jobs 2023
```SQL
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
```
## Most optimal skills for data analyst jobs in 2023

The analysis compares **skill demand and salary paid** across 25 skills to identify those offering a good balance between employment opportunities and earnings.

### Visualization: Demand vs. salary

The scatter plot below shows how frequently each skill was in demand compared with its associated salary. Skills farther to the right have higher demand, while those higher up have higher salaries.

### Key insights

- **Python:** Recorded the highest demand count (236), with a salary of 101,397. It offers a strong balance between demand and salary.
- **Tableau:** Ranked second in demand (230), with a salary of 99,288.
- **R:** Recorded a demand count of 148 and a salary of 100,499, making it another strong option.
- **Go:** Recorded the highest salary (115,320), but its demand count was only 27.
- **Snowflake:** Offered a relatively high salary of 112,948, with a demand count of 37.
- **Power BI:** Recorded a demand count of 110 and a salary of 97,431.
- **Confluence:** Recorded the second-highest salary (114,210), but had the lowest demand count (11).

### Conclusion

**Python stands out as the most balanced skill** in this dataset because it combines the highest demand with a salary above 100,000. Tableau and R also demonstrate strong demand, while Go and Snowflake stand out more for their salary figures than their demand.

These findings describe the supplied 2023 dataset, not necessarily today's job market.
![Top 25 most optimal skills](Assets/skills_demand_salary.png)
***The Scatter Plot chart shows *top twenty-five most optimal Skills* for data jobs in year 2023.***


# **What I learned from the 2023 data analyst job analysis**

- **SQL was the most in-demand skill.** It recorded 92,628 mentions, more than twice the count for Power BI.
- **Excel ranked second**, with 67,031 mentions, showing that spreadsheet skills remained in high demand.
- **Python ranked third**, with 57,326 mentions. In the separate analysis of skills and salaries, it also had the highest demand count and a salary figure above 100,000.
- **Tableau and Power BI both featured among the top five skills**, with Tableau recording more mentions than Power BI.
- **Higher demand did not always mean higher pay.** Go had the highest salary figure in the skills-and-salary analysis, but its demand count was much lower than Python’s.
- **Python stood out for its balance of demand and pay.** It was a useful skill to prioritise when considering both measures.
- **I learned to compare demand and salary separately** before deciding which skills to develop. A high salary alone does not tell me how many opportunities a skill may offer.
- **I learned to use visualisations to communicate findings.** Bar charts made skill rankings easy to compare, while a scatter plot showed the relationship between demand and salary.

# Conclusion
## **Overall Conclusion – 2023 Data Jobs Analysis**

The analysis of the 2023 data job market provides useful insights into the highest-paying data careers, the skills employers demand, and the relationship between technical skills and salary potential.

The key conclusions from the datasets are:

1\. **Data careers offer different earning opportunities:** The analysis of data job salaries highlights the importance of comparing job roles and their earning potential when considering a career in the data industry.

2\. **SQL is a fundamental skill:** SQL recorded the highest demand in the top-five in-demand skills dataset, with 92,628 mentions. This demonstrates the importance of database querying and data management in data-related jobs.

3\. **Excel remains highly relevant:** With 67,031 mentions, Excel ranked second. This shows that spreadsheet management, data organisation and analysis remain valuable capabilities.

4\. **Python is a highly valuable skill:** Python ranked third in the top-five demand dataset, with 57,326 mentions. In the optimal skills dataset, it recorded the highest demand count of 236 and a salary figure of 101,397.

5\. **Data visualisation tools are important:** Tableau and Power BI ranked among the top five in-demand skills, recording 46,554 and 39,468 mentions respectively. This highlights the importance of presenting analytical findings through reports and dashboards.

6\. **High salary does not always mean high demand:** Go recorded the highest salary figure of 115,320 in the optimal skills dataset but had a demand count of only 27. This shows that some specialised skills may offer higher salaries despite having fewer job-demand mentions.

7\. **Cloud and data engineering technologies have earning potential:** Snowflake, Azure, AWS and Hadoop recorded relatively high salary figures in the optimal skills dataset, demonstrating the value of specialised technical capabilities.

8\. **The best skills should balance demand and salary:** Python, Tableau and R stand out because they combine relatively high demand counts with salary figures close to or above 100,000 in the optimal skills dataset.

### **Final conclusion**

Overall, the 2023 data job market analysis shows that becoming a successful data professional requires a combination of foundational and specialised technical skills. SQL, Excel and Python are particularly important for building a strong foundation, while Tableau and Power BI support effective data visualisation and reporting. Specialised technologies such as Snowflake, Azure, AWS and Hadoop also demonstrate attractive salary figures.

The analysis further shows that choosing a career skill should not depend on salary alone. Job demand, earning potential and the relevance of a skill to different data roles should all be considered. Ultimately, combining database management, programming, data analysis and visualisation skills can provide a strong foundation for pursuing opportunities in the data industry.
