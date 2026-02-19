
WITH job_salary_and_company_name AS 
(SELECT job_id,
    job_title,
    job_location,
    job_schedule_type,
    job_country,
    salary_year_avg,
    name as company_name
FROM job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE (job_title_short = 'Data Analyst') AND (salary_year_avg IS NOT NULL)
    and (job_work_from_home = TRUE)
ORDER BY salary_year_avg

),

skills_and_job AS(
    SELECT job_id,
        skills_dim.skills
    FROM skills_job_dim
        LEFT JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    
)




SELECT job_title,
        job_country,
        company_name,
        salary_year_avg,
        skills
FROM job_salary_and_company_name
LEFT JOIN skills_and_job on job_salary_and_company_name.job_id = skills_and_job.job_id
WHERE skills is not null
ORDER BY salary_year_avg DESC
