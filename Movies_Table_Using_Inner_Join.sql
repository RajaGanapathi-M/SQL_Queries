create table act_mst (
	act_id int auto_increment primary key,
    act_name varchar(500) unique
);

create table lang_mst (
	lang_id int auto_increment primary key,
    lang_name varchar(500) unique
);

insert into act_mst (act_name)
select distinct(act_name) from movies
order by act_name;

insert into lang_mst (lang_name)
select distinct(lang) from movies
order by lang;

select * from act_mst;
select * from lang_mst;

create table mov_det(
	rel_year int,
    mov_name varchar(500),
    dir_name varchar(100),
    lang_id int,
    act_id int);
    
select * from mov_det;

insert into mov_det(
select
    m.rel_year,
    m.mov_name,
    m.dir_name,
    a.act_id,
    l.lang_id
from movies m
inner join act_mst a
    on m.act_name = a.act_name
inner join lang_mst l
    on m.lang = l.lang_name);
    
select * from mov_det;
    
-- 1. Display all movie details from the table.
select
    a.act_name,
    l.lang_name,
    m.rel_year,
    m.mov_name
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id
inner join lang_mst as l
    on m.lang_id = l.lang_id;
    
select lang from movies;
use movie;
rollback;

-- 2. Display only the movie_name and actor_name for all movies. 
select
    a.act_name,
    m.mov_name
from mov_det m
inner join act_mst a
    on m.act_id = a.act_id;

select * from lang_mst;

-- 3. Show all movies released in the year 2020. 
select
    m.mov_name
from mov_det m
inner join act_mst a
    on m.act_id = a.act_id
where m.rel_year = 2020;

-- 4. Retrieve all movies acted by a specific actor (e.g., “Vijay”).
select
	m.mov_name,
    a.act_name
from mov_det m
inner join act_mst a
    on m.act_id = a.act_id
where a.act_name = 'Vijay';

-- 5. List movies directed by a particular director.
select mov_name, dir_name
from mov_det
where dir_name = "I. V. Sasi";

-- 6. Show all movies in the Tamil language.
select
    m.mov_name,
    l.lang_name
from mov_det as m
inner join lang_mst as l
    on m.lang_id = l.lang_id
where lang_name in ("Tamil");

-- 7. Display distinct movie release languages.
select distinct l.lang_name
from mov_det as m
inner join lang_mst as l
    on m.lang_id = l.lang_id;

-- 8. Show unique actor names from the table.
select distinct a.act_name
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id;

-- 9. Show all movies whose name starts with the letter 'K'.
select *
from mov_det
where mov_name like "K%";

-- 10. Display all movies released between 2010 and 2020.
select *
from mov_det
where rel_year between 2010 and 2020;

-- B. Filtering & Sorting

-- 11. Show all movies sorted by release_year in ascending order.
select
    rel_year,
    mov_name
from mov_det
order by rel_year;

-- 12. Show all movies sorted by movie_name in alphabetical order.
select mov_name
from mov_det
order by mov_name;

-- 13. List the latest 10 movies based on release_year.
select
    m.rel_year,
    m.mov_name,
    a.act_name,
    l.lang_name,
    m.dir_name
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id
inner join lang_mst as l
    on m.lang_id = l.lang_id
order by rel_year desc
limit 10;

-- 14. List old (earliest) 10 movies.
select
    m.rel_year,
    m.mov_name,
    a.act_name,
    l.lang_name,
    m.dir_name
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id
inner join lang_mst as l
    on m.lang_id = l.lang_id
order by rel_year
limit 10;

-- 15. Show movies where actor_name contains the word "Khan".
select
    rel_year,
    mov_name,
    act_name
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id
where act_name like "%Khan%";

-- C. Aggregate Functions

-- 16. Count the total number of movies in the table.
select count(*)
from mov_det;

-- 17. Count how many movies are released in each language.
select lang_name, count(*)
from mov_det as m
inner join lang_mst as l
    on m.lang_id = l.lang_id
group by lang_name;

-- 18. Find the number of movies acted by each actor.
select act_name, count(*)
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id
group by act_name;

-- 19. Find the number of movies directed by each director.
select dir_name, count(*)
from mov_det as m
group by dir_name;

-- 20. Find how many movies were released each year.
select rel_year, count(*)
from mov_det as m
group by rel_year;

-- 21. Identify the year with the highest number of movie releases.
select rel_year, count(*)
from mov_det as m
group by rel_year
order by count(*) desc
limit 1;

-- 22. Find the actor who acted in the most movies.
select act_name, count(*)
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id
group by act_name
order by count(*) desc
limit 1;

-- 23. Find the director with the maximum number of films.
select dir_name, count(*)
from mov_det as m
where dir_name != ""
group by dir_name
order by count(*) desc
limit 1;

-- D. GROUP BY + HAVING

-- 24. List languages that have more than 100 movies.
select lang_name, count(*)
from mov_det as m
inner join lang_mst as l
    on m.lang_id = l.lang_id
group by lang_name
having count(*) > 100;

-- 25. List actors who acted in more than 10 movies.
select act_name, count(*)
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id
group by act_name
having count(*) > 10;

-- 26. List directors who directed at least 5 movies.
select dir_name, count(*)
from mov_det as m
group by dir_name
having count(*) >= 5;

-- 27. Find years where more than 50 movies were released.
select rel_year, count(*)
from mov_det
group by rel_year
having count(*) > 50;

-- 28. List actors who have worked in more than 3 languages.
select act_name, count(distinct lang_name)
from mov_det as m
inner join act_mst as a
    on m.act_id = a.act_id
inner join lang_mst as l
    on m.lang_id = l.lang_id
group by act_name
having count(distinct lang_name) > 3;