SELECT 
company_dim.name as company_name
    from 
    job_postings_fact  
    JOIN
    company_dim 
    on job_postings_fact.company_id=company_dim.company_id
    where
    job_postings_fact.job_health_insurance= true
    and  EXTRACT(quarter from job_posted_date)=2
    and EXTRACT(year from job_posted_date)=2023

    group by company_dim.name;
    