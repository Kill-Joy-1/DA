/*
answer: what are the most optimal skills to learn ?
identify skills in high demand and associated with highest avg salaries for data analyst roles 
concentrate on job location remote or not with specified salaries  
*/


    with skills_demand as (
        SELECT 
        skills_dim.skill_id,
            skills_dim.skills,
            COUNT(skills_job_dim.job_id) AS demand_count
        FROM job_postings_fact
        INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
        INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
        WHERE job_postings_fact.job_title_short = 'Data Analyst' and
        salary_year_avg is not NULL AND
        job_work_from_home = true 
        GROUP BY skills_dim.skill_id
        
        
    ), average_salary as (
        SELECT 
        skills_job_dim.skill_id,
            round(avg(job_postings_fact.salary_year_avg),0) as avg_salary
        FROM job_postings_fact
        INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
        INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
        WHERE job_postings_fact.job_title_short = 'Data Analyst' and
        salary_year_avg is not NULL and
        job_work_from_home = true
        GROUP BY skills_job_dim.skill_id
        
        
    )

    SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary

    FROM
    skills_demand 
    inner join average_salary on skills_demand.skill_id=average_salary.skill_id
    WHERE demand_count>10
    ORDER BY
    avg_salary DESC,
    demand_count DESC
    LIMIT 25;



