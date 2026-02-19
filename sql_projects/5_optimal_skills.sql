WITH skills_and_demand AS (

SELECT skills_dim.skills,
    skills_dim.skill_id,
    COUNT(skills_job_dim.job_id) as demands
FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE (job_title_short='Data Analyst') AND (job_location='Anywhere')
GROUP BY skills_dim.skill_id
LIMIT 10
),

skills_and_salary AS (

SELECT skills_dim.skills,
        skills_dim.skill_id,
        ROUND(AVG(salary_year_avg),0) as avg_salary
FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE (job_title_short='Data Analyst') AND (job_location='Anywhere') AND (salary_year_avg IS NOT NULL)
GROUP BY skills_dim.skill_id
LIMIT 10
)

SELECT skills_and_demand.skills,
        skills_and_demand.demands,
        avg_salary
FROM skills_and_demand
INNER JOIN skills_and_salary ON skills_and_demand.skill_id = skills_and_salary.skill_id
