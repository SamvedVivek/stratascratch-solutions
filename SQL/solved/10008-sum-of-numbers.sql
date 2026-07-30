-- Sum Of Numbers
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10008-sum-of-numbers

with cte as(select *,case
when `index`<5 then "lesser"
when `index`>5 then "greater"
end as boolcol
from transportation_numbers)
select sum(number) from cte where not boolcol is null group by boolcol
