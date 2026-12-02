/*

Question : what are the most demanded skills in India

*/

SELECT 
    sd.skills,
    count(jpf.*) as demand_count
FROM job_postings_fact jpf
INNER JOIN skills_job_dim as sjd    
on jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd
on sjd.skill_id = sd.skill_id
where jpf.job_title_short = 'Data Engineer'
and jpf.job_country = 'India'
group by sd.skills
order by demand_count desc
limit 10;

/*

┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29766 │
│ python     │        27049 │
│ aws        │        17026 │
│ azure      │        16189 │
│ spark      │        15744 │
│ databricks │         9186 │
│ hadoop     │         8563 │
│ java       │         8552 │
│ snowflake  │         8534 │
│ pyspark    │         8331 │
└────────────┴──────────────┘
  10 rows         2 columns
  
  */

