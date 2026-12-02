
Select 
jpf.job_id,
cd.name as company_name,
jpf.job_title_short,
jpf.job_location
from job_postings_fact as jpf
left join
company_dim as cd
on jpf.job_id = cd.company_id
limit 10;

Select 
jpf.job_id,
cd.name as company_name,
jpf.job_title_short,
jpf.job_location
from job_postings_fact as jpf
right join
company_dim as cd
on jpf.job_id = cd.company_id
limit 10;


select 
jpf.job_id,
jpf.job_title_short,
jpf.job_location,
sjd.skill_id,
sd.skills
 from job_postings_fact as jpf
 INNER join skills_job_dim as sjd
 on jpf.job_id = sjd.job_id
 INNER join skills_dim as sd
 on sjd.skill_id = sd.skill_id
 limit 10;

select * from skills_job_dim limit 10;

select * from skills_dim limit 10;


select 
cd.name,
count(jpf.job_id) as posting_count
from job_postings_fact as jpf
left join company_dim as cd
on jpf.company_id = cd.company_id
where jpf.job_country = 'United States'
group by cd.name
having count(jpf.job_id) > 3000
Order by posting_count desc
limit 10;


explain
select 
cd.name,
count(jpf.job_id) as posting_count
from job_postings_fact as jpf
left join company_dim as cd
on jpf.company_id = cd.company_id
where jpf.job_country = 'United States'
group by cd.name
having count(jpf.job_id) > 3000
Order by posting_count desc
limit 10;


explain analyze
select 
cd.name,
count(jpf.job_id) as posting_count
from job_postings_fact as jpf
left join company_dim as cd
on jpf.company_id = cd.company_id
where jpf.job_country = 'United States'
group by cd.name
having count(jpf.job_id) > 3000
Order by posting_count desc
limit 10;
