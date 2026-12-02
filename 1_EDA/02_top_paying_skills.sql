/*

Hightest paying skills

*/



SELECT 
    sd.skills,
    round(median(jpf.salary_year_avg),1) as median_salary,
    count(jpf.*) as demand_count
FROM job_postings_fact jpf
INNER JOIN skills_job_dim as sjd    
on jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd
on sjd.skill_id = sd.skill_id
where jpf.job_title_short = 'Data Engineer'
and jpf.job_country = 'India'
group by sd.skills
having count(jpf.*) > 100
order by 
median_salary desc
limit 25;


/*

┌───────────────┬───────────────┬──────────────┐
│    skills     │ median_salary │ demand_count │
│    varchar    │    double     │    int64     │
├───────────────┼───────────────┼──────────────┤
│ perl          │      151750.0 │          301 │
│ microstrategy │      147500.0 │          236 │
│ go            │      147500.0 │         1439 │
│ mysql         │      147500.0 │         2626 │
│ numpy         │      147500.0 │          894 │
│ neo4j         │      147500.0 │          356 │
│ no-sql        │      147500.0 │          384 │
│ splunk        │      147500.0 │          302 │
│ jupyter       │      147500.0 │          366 │
│ javascript    │      147500.0 │          991 │
│ bitbucket     │      147500.0 │          625 │
│ bash          │      147500.0 │          649 │
│ docker        │      147500.0 │         2980 │
│ airflow       │      147500.0 │         7529 │
│ looker        │      147500.0 │          980 │
│ jenkins       │      147500.0 │         2914 │
│ redis         │      147500.0 │          470 │
│ php           │      147500.0 │          110 │
│ sheets        │      147500.0 │          112 │
│ mongo         │      147500.0 │          334 │
│ git           │      147500.0 │         4537 │
│ pandas        │      147500.0 │         1637 │
│ db2           │      147500.0 │          348 │
│ unix          │      147500.0 │         1761 │
│ gitlab        │      147500.0 │          703 │
└───────────────┴───────────────┴──────────────┘
  25 rows                            3 columns

  