    SELECT
    job_title_short,
    company_id,
    job_location
    FROM january_jobs
    WHERE EXTRACT (quarter from job_posted_date)=1
    and salary_year_avg>70000


    union

    SELECT
    job_title_short,
    company_id,
    job_location
    FROM february_jobs
    WHERE EXTRACT (quarter from job_posted_date)=1
    and salary_year_avg>70000

    UNION


    SELECT
    job_title_short,
    company_id,
    job_location
    FROM march_jobs
    WHERE EXTRACT (quarter from job_posted_date)=1
    and salary_year_avg>70000





SELECT
quarter1_job_postings.job_title_short,
quarter1_job_postings.job_location,
quarter1_job_postings.job_via,
quarter1_job_postings.job_posted_date::DATE,
quarter1_job_postings.salary_year_avg
from(
    SELECT * 
    from january_jobs
    UNION all
    SELECT*
    from february_jobs
    UNION all
    SELECT*
    from march_jobs
) as quarter1_job_postings

where quarter1_job_postings.salary_year_avg>70000 and
quarter1_job_postings.job_title_short='Data Analyst'