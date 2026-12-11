-- Netflix Project

CREATE TABLE netflix
	(
	show_id	VARCHAR(10),
	type VARCHAR(10),
	title VARCHAR(200),
	director VARCHAR(300),
	cast VARCHAR(1000),
	country	VARCHAR(200),
	date_added VARCHAR(200),
	release_year IN
	rating
	duration
	listed_in
	description
	);


select * from netflix;


-- 1. Count the number of Movies vs TV Shows.

select 
	type,
	count(*) 
from netflix
group by 1;

-- 2. Find the most common rating for movies and TV shows.

select * 
from
(select 
	type,
	rating,
	count(*),
	rank() over(Partition by type order by count(*) desc) as ranking
from netflix
group by 1,2
) as t1
where ranking =1;

-- 3. List all movies released in a specific year (e.g., 2020).

select * from netflix
where release_year = '2020' and type ='Movie';


-- 4. Find the top 5 countries with the most content on Netflix.

select 
	unnest(string_to_array(country, ',')) as new_country,
	count(show_id)
from netflix
group by 1
order by count(show_id) desc
limit 5


-- 5. Identify the longest movie

SELECT *
FROM netflix
WHERE type = 'Movie' and duration is not null
ORDER BY CAST(SPLIT_PART(duration, ' ', 1) AS INTEGER) DESC
LIMIT 1;


-- 6. Find content added in the last 5 years

select 
	*
from netflix
where 
	to_date(trim(date_added), 'Month DD, YYYY') >= current_date - INTERVAL '5 years';


-- 7. Find all the movies/TV shows by director 'Rajiv Chilaka'!
select * from netflix
where director ilike '%Rajiv Chilaka%';


-- 8. List all TV shows with more than 5 seasons.
select 
	*	
from netflix
where 
	type ='TV Show' 
	and split_part(duration, ' ', 1)::numeric > 5;


-- 9. Count the number of content items in each genre
select 
	unnest(string_to_array(listed_in, ',')) as listed_in,
	count(*) as total_content
from netflix
group by 1
order by 2 desc;


-- 10.Find each year and the average numbers of content release in India on netflix.return top 5 year with highest avg content release! (DOUBTS)

select 
	EXTRACT(YEAR FROM to_date(date_added, 'Month DD, YYYY')) as year,
	count(*) as yearly_count,
	round(count(*)::numeric/(select count(*) from netflix where country = 'India')::numeric * 100,2) as avg_content_per_year
from netflix
where country = 'India'
group by 1;


-- 11. List all movies that are documentaries.
select * from netflix
where 
	type = 'Movie'
	and listed_in ilike '%Documentaries%';


-- 12. Find all content without a director.
select * from netflix
where director is null;


-- 13. Find how many movies actor 'Salman Khan' appeared in last 10 years!.
select * from netflix
where 
	casts ilike '%Salman Khan%'
	and release_year > EXTRACT(YEAR FROM CURRENT_DATE) - 10


-- 14. Find the top 10 actors who have appeared in the highest number of movies produced in India.
select 
	unnest(string_to_array(casts, ',')) as actors,
	count(*)
from netflix
where 
	country ilike '%India%'
	and casts is not null
group by 1
order by 2 desc
limit 10;

-- 15. Categorize the content based on the presence of the keywords 'kill' and 'violence' in the description field. 
-- Label content containing these keywords as 'Bad' and all content as 'Good'. Count how many items fall into each category.
with cte as (
	select 
		*,
		case 
			when description ilike '%kill%' or description ilike '%violence%' then 'Bad_content'
			else 'GOOD'
		end as descp
	from netflix
)
select 
	descp,
	count(*) as count_of_items
from cte
group by descp
order by 2 desc;