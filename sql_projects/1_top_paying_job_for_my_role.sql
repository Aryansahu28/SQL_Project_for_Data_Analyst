SELECT job_title_short,
    PERCENTILE_CONT(0.5) WITHIN GROUP (
        order by salary_year_avg
    ) AS median_salary
FROM job_postings_fact
GROUP BY job_title_short
ORDER BY median_salary DESC;

