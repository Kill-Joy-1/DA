SELECT 
company_id,
name as company_name 
from company_dim
where company_id in (
SELECT 
company_id
FROM
job_postings_fact
where 
job_no_degree_mention = true
ORDER BY company_id)

with company_job_count as (
SELECT
company_id,
count(*) as total_jobs
from
job_postings_fact
GROUP BY
company_id)

SELECT company_dim.name as company_name,
company_job_count.total_jobs
from company_dim
left join company_job_count on company_job_count.company_id=company_dim.company_id
ORDER BY
total_jobs desc


with skill_counts as(
    SELECT 
    skill_id,
    count(*)as skill_count
    from 
    skills_job_dim
    GROUP BY
    skill_id
)

SELECT
skills_dim.skills as skill_name,
skill_counts.skill_count
from
skill_counts
join
skills_dim on skill_counts.skill_id = skills_dim.skill_id
ORDER BY
skill_counts.skill_count desc
limit 5;


WITH company_job_count AS (
    SELECT
        company_id,
        COUNT(*) AS total_postings
    FROM
        job_postings_fact
    GROUP BY
        company_id
)
SELECT
    company_dim.name AS company_name,
    company_job_count.total_postings,
    CASE
        WHEN company_job_count.total_postings < 10 THEN 'Small'
        WHEN company_job_count.total_postings BETWEEN 10 AND 50 THEN 'Medium'
        ELSE 'Large'
    END AS company_size
FROM
    company_job_count
JOIN
    company_dim ON company_job_count.company_id = company_dim.company_id
ORDER BY
    company_job_count.total_postings DESC;