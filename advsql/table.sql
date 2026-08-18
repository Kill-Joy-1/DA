CREATE table january_jobs as
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(month from job_posted_date)=1;

CREATE table february_jobs as
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(month from job_posted_date)=2;    


CREATE table march_jobs as
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(month from job_posted_date)=3;


SELECT job_posted_date
FROM march_jobs;     
