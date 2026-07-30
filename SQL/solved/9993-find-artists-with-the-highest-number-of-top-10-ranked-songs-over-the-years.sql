-- Find artists with the highest number of top 10 ranked songs over the years
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9993-find-artists-with-the-highest-number-of-top-10-ranked-songs-over-the-years

with cte as(select  distinct artist,count(distinct trackname) as cnt from spotify_worldwide_daily_song_ranking where date_format(stream_date,"%Y%")=2017 and  `position`<=10 group by artist order by cnt desc),
cte2 as(select *, dense_rank() over(order by cnt desc) as rnk from cte)
select  artist, cnt from cte2 where rnk=1
