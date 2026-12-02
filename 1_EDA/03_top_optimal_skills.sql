/*

Top optimal skills

*/



SELECT 
    sd.skills,
    round(median(jpf.salary_year_avg),1) as median_salary,
    --count(jpf.*) as demand_count,
    count(jpf.*) as corrected_demand_count,
    round(LN(count(jpf.*)),1) as ln_demand_count,
    round((median(jpf.salary_year_avg) * LN(count(jpf.*)))/1_000_000,2) as optimal_score

FROM job_postings_fact jpf
INNER JOIN skills_job_dim as sjd    
    on jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd
    on sjd.skill_id = sd.skill_id
where 
jpf.job_title_short = 'Data Engineer'
and jpf.job_country = 'India'
and salary_year_avg IS NOT NULL
group by sd.skills
having count(jpf.*) > 100
order by 
optimal_score desc
limit 25;

/*
┌─────────┬───────────────┬────────────────────────┬─────────────────┬───────────────┐
│ skills  │ median_salary │ corrected_demand_count │ ln_demand_count │ optimal_score │
│ varchar │    double     │         int64          │     double      │    double     │
├─────────┼───────────────┼────────────────────────┼─────────────────┼───────────────┤
│ python  │      145025.0 │                    242 │             5.5 │           0.8 │
│ spark   │      131580.0 │                    133 │             4.9 │          0.64 │
│ sql     │      110000.0 │                    236 │             5.5 │           0.6 │
│ azure   │      110000.0 │                    137 │             4.9 │          0.54 │
│ aws     │       96773.0 │                    142 │             5.0 │          0.48 │
└─────────┴───────────────┴────────────────────────┴─────────────────┴───────────────┘
*/

