-- Premium vs Freemium
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10300-premium-vs-freemium

with cte as(select downloads,mu.user_id,ma.acc_id,paying_customer,`date`,case when paying_customer="yes" then downloads else 0 end as YES,case when paying_customer="no" then downloads else 0 end as `NO` from ms_user_dimension as mu join ms_acc_dimension as ma on mu.acc_id=ma.acc_id join ms_download_facts as mf on mf.user_id=mu.user_id ),
cte2 as(select `date`,sum(YES) as s1,sum(`NO`) as s2 from cte group by `date`)
select * from cte2 where s2>s1
