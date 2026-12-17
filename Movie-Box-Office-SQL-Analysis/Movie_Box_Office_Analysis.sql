# 1 Write a query to get Total films released
	Select count(filmID) as total_flims from box_office;                                                       

#2	Write a query to get Total budget
select sum(budget_in_crores) AS Total_budget from box_office;

#3	Write a query to get Total worldwide collection 
select round(Sum(Worldwide_Collection_in_Crores), 2)as Total_Worldwide_Collection from box_office;

#4	Write a query to get Total First day collection worldwide ?
select sum(First_Day_Collection_Worldwide_in_Crores) as First_day_collection from box_office;

#7	Top 10 filmsbased on world wide collections. Display films,collections	
select Title, sum(worldwide_collection_in_crores)as worldwide_collection from box_office group by Title 
order by worldwide_collection desc limit 10;

#8	Total Number of films released by year
select rel_date, count(filmId) as Total_films from box_office group by rel_date;

#9	Top 10 filmsbased on india collections.Display films,collections	
select Title, sum(India_Gross_Collection_in_Crores) as India_collection from box_office group by Title 
order by India_collection desc ;

# 12 Weekday wise films released,Display week name and no of films released
select dayname(rel_date) Weeknames, count(FilmID) Total_films from box_office group by Weeknames;


#13Write a query to get OTT platofrm wise movies count
select trim(OTT_platform) as OTT_Platform, count(*) as Total_count from box_Office 
group by trim(OTT_Platform) order by total_count desc;

#14	Top 10 Directors by films released
select distinct b.Directorname, count(a.filmID) as Total_flims from box_office a left join director_tb b on 
a.DirectorID = b.Director_ID group by b. directorname order by total_flims desc limit 10;

#16	Top10 lead actors by world wide collection
Select lead_actor_actress, round(sum(worldwide_collection_in_crores),2) as worldwide_collection from box_office group by lead_actor_actress
order by worldwide_collection desc limit 10;

select lead_actor_actress, worldwide_collection_in_crores as worldwide_collection from box_office 
order by Worldwide_Collection_in_Crores desc limit 10;

#17 Top 10 movies by IMDb rating
SELECT Title, IMDb_Rating FROM box_office ORDER BY IMDb_Rating DESC, Title ASC LIMIT 10;

#19 Write a query to get 5 longest run time movies
select Title, runtime from box_office order by runtime desc, title asc limit 5;

#20 Write a query to get 5 shortest run time movies
select Title, runtime from box_office order by runtime Asc, title limit 5;

#21 Top7 movies by world wide collection in Bollywood
select Title, Worldwide_Collection_in_Crores as worldwide_collection from box_office order by worldwide_collection desc,
title asc limit 7;

#26 Write query to display industry and verdict wise films count
select Industry,verdict,count(*) total from box_office group by Industry, verdict order by total desc;

# 27 Write query to get films based on budget in Bollowood
select Title, budget_in_crores from box_office where Industry = 'Bollywood' order by budget_in_crores desc ;

#32 Top 5 movies by IMDb rating from Bollowood
select title, IMDb_Rating from box_office where industry = 'sandalwood' order by IMDb_rating desc limit 5;

#37 Write a query to get language wise budget?
select b.lang, sum(a.budget_in_crores) as Budget from box_office a inner join language_tb b on a.languageID = b.languageID
group by b.lang order by budget desc;


#38 Write a query to get language wise how many directors are there?
select b.lang, count(distinct a.directorID) director from box_office a inner join language_tb b on a.languageid = b.LanguageID group by b.lang 
order by director desc;

#39 Write a query to get language wise worldwide total collection ?
select b.lang, round(sum(a.Worldwide_Collection_in_Crores),2) Worldwide_Collection from box_office a inner join language_tb b on 
a.LanguageID = b.LanguageID
group by b.lang order by worldwide_collection desc;

#40 Write a query to get language, lead actor/actress wise films they acted?
select b.lang, a.Lead_Actor_Actress, a.Title from box_office a inner join language_tb b on a.LanguageID = b.LanguageID 
order by Lead_Actor_Actress asc;

#41 Write a query to get language, year wise films released?
select b.lang, a.Title, a.rel_date from box_office a inner join language_tb b on a. LanguageID = b.LanguageID
order by rel_date, title;

#42 Write a query to get films which was not released on overseas?
select title from box_office where Overseas_Collection_in_Crores = 0;

#43 Write a query to get language wise top 3 longest runtime moves?
select b.lang, a.title, a.runtime from box_office a inner join language_tb b on a.LanguageID = b.LanguageID
order by runtime desc limit 3;

#45 Write a query to get language wise top 5 films based first day collections?
select a.title, b.lang, a.First_Day_Collection_Worldwide_in_Crores as firstday_collection from box_office a inner join language_tb b
on a.LanguageID = b.LanguageID order by a.firstday_collection desc limit 5;

#46 Write a query to get language wise top 5 films based India gross collections?

select * from (select a.title, b.lang, a.India_gross_collection_in_crores, row_number() 
over(partition by lang order by a.India_gross_collection_in_crores desc) Top_5 from box_office a inner join language_tb b on
a.LanguageID = b.LanguageID)a where Top_5 <=5;

# 47 Write a query to get language, Director wise films count?
 
select b.Lang, c.Directorname, count(a.FilmID) as Total_films from box_office a inner join language_tb b
on a.LanguageID = b.LanguageID
inner join director_tb c on a.DirectorID = c.Director_ID group by b.Lang, c.DirectorName;

#48 Write a query to get language wise OTT platofrm wise fims count?
select b.Lang, a.OTT_Platform, count(a.FilmID) Total_films from box_office a inner join language_tb b on a.LanguageID = b.LanguageID
group by b.lang,a.OTT_Platform order by total_films desc;

# 50 Write a query to get director wise number of fims released in from year 2017 to 2019 

select a.rel_date, b.DirectorName, Count(a.FilmID) Total_films from box_office a inner join director_tb b
on a.directorID = b.Director_ID
where Year(a.rel_date) between 2017 and 2019 group by a.rel_date, b.DirectorName order by a.rel_date asc;

#51 Write a query to get director wise world wide collections?
select b.DirectorName, round(Sum(a.Worldwide_Collection_in_Crores),2)Total_worldwide_collection from box_office a 
inner join director_tb b on a.DirectorID = b.Director_ID group by b.DirectorName;


#55 Write a query to get director, lead actor/actress and number of films? 
select b.DirectorName, a.Lead_Actor_Actress, count(a.filmId) total_films from box_office a inner join director_tb b
on a.DirectorID = b.Director_ID group by b.DirectorName, a.Lead_Actor_Actress order by total_films desc;

#56 Write a query to get films which is having budget on between 150 crores and 277 crores?
select Title, Budget_In_Crores from box_office where Budget_In_Crores between 150 and 277 order by Budget_In_Crores desc; 

#57 Write a query to get director, week name wise films released?
select b.DirectorName, dayname(a.rel_date) as week_name, count(a.filmid)from box_office a inner join director_tb b
on a.directorid = b.director_id group by b.DirectorName, dayname(rel_date);

#58 Write a query to get OTT platofrm and director wise films released?
select b.DirectorName, OTT_platform, count(filmid) as Total_film from box_office a inner join director_tb b
on a.directorID = b.director_ID group by b.directorname, Ott_Platform order by total_film desc;

#59 Write a query to get director wise films released on Friday only?
select b.DirectorName, count(filmID)Total_films from box_office a inner join director_tb b
on a.DirectorID = b.Director_ID where dayname(rel_date) = 'Friday' group by b.DirectorName order by Total_films desc;

#60 Write a query to get films based on IMDb reating between 6.5 and 7.7?
select Title, IMDB_Rating from box_office where IMDB_rating between 6.5 and 7.7 order by imdb_rating desc;

#62 Write a query to get films with highest budget based flop verdict?
select Title, Budget_in_Crores, verdict from box_office where verdict = 'flop' order by Budget_in_Crores desc;

# 63 Write a query to get total number of directors?
select Count(Director_ID) Total_No_Of_director from director_tb;

#64 Write a query to get vedridct wise total films released?
select verdict, count(*) Total_films from box_office group by verdict order by Total_films desc;

#65 Write a query to get top 10 directors based number of films?
select B.DirectorName, Count(*) Total_films from box_office a inner join director_tb b on a.DirectorID = b.Director_ID
group by DirectorName order by Total_films desc limit 10;

#66Write a query to get top 5 directors based on world wide collections and also industry wise?
with cte as (select b.DirectorName, a.Industry, Round(Sum(a.Worldwide_Collection_in_Crores),2) as Worldwide_collections
from box_office a inner join director_tb b on a.DirectorID = b.Director_ID group by b.DirectorName, a.Industry),
cte1 as (select *, rank() over(partition by Industry order by Worldwide_collections desc) as Rnk from Cte)
select * from cte1 where Rnk <=5;


#67Write a query to get top 3 directors based on India gross collections in Bollowood industry
select b.DirectorName, Round(Sum(a.India_gross_collection_in_Crores),2) total_India_Gross_Collection from box_office a 
inner join director_tb b on a.DirectorID = b.Director_ID where Industry = 'bollywood' 
group by b.DirectorName order by total_India_Gross_Collection desc limit 3;

#73 Write query to get director,language,genere films count?
select c.directorName, b.lang, d.genre, count(a.filmid) count_films from box_office a inner join director_tb c
on a.DirectorID = c.director_id inner join language_tb b on a.LanguageID = b.LanguageID inner join genere_tb d
on a.genreId = d.GenreID group by c.directorName, b.lang, d.genre order by count_films desc;


#74 Write a query to genere wise budget?
Select b.genre, a.Budget_in_Crores from box_office a inner join genere_tb b on a. genreid = b.genreid
order by a.Budget_in_Crores desc;

#78 Write a query to get genere wise top 2 longest run time movies?
select b.Genre, a.RunTime from box_office a inner join  genere_tb b on a.GenreID = b.GenreID order by RunTime desc limit 2;

#79 Write a query to get genere wise bottom shortest runtime movies?
select b.Genre, a.RunTime from box_office a inner join  genere_tb b on a.GenreID = b.GenreID order by RunTime asc limit 2;

#81 Write a query to get genere, OTT platform wise films count?
select b.Genre, a.Ott_platform, count(a.FilmID) as Total_Films from box_office a inner join genere_tb b
on a.GenreID = b.GenreID group by b.Genre, a.Ott_platform order by Total_Films desc;

#88 Write a query to get lead actors/actress wise,genere and films count?
select a.Lead_actor_actress, b.genre, count(filmid) Total_films from box_office a inner join genere_tb b
on a.GenreID = b.GenreID group by a.Lead_actor_actress,  b.genre order by Total_films desc;

#89 Write a query to get 5th rank movie based on Worldwide total collections?
select * from (select a.Title, a.Worldwide_Collection_in_Crores, rank() over(order by a. Worldwide_Collection_in_Crores desc) Rnk
from box_office a)a where Rnk = 5;

#90Write a query to get 5th rank movie by industry wise based on Worldwide_Collection_in_Crores 
Select * from (Select Title, Industry,  Worldwide_Collection_in_Crores, rank() over 
(partition by Industry order by Worldwide_Collection_in_Crores desc) Rnk from box_office)a
where Rnk = 5;

#91 Write a query to get 3rd rank movie by industry wise based on IMDb Ratings?
select * from (select Title, Industry IMDb_Rating, row_number() over (partition by Industry order by IMDb_Rating desc) 
top_3rd_Imdb_rating from box_office)a where top_3rd_Imdb_rating = 3;

#92 Write a stored procedure to get top 5 films based on India gross colelctions?
	
select * from
(select Title, India_Gross_Collection_in_Crores, row_number() over (order by India_Gross_Collection_in_Crores desc) 
Top_Gross_collection from box_office)a where Top_gross_collection <=5;

delimiter %%
create procedure  Top5FilmsIndiaGrossCollection (	
)
begin
select * from 
(select Title, India_Gross_Collection_in_Crores, row_number() over (order by India_Gross_Collection_in_Crores desc) 
Top_Gross_collection from box_office)a where Top_gross_collection <=5;
end %%

call `Top5FilmsIndiaGrossCollection`

Write a stored procdure to get industry Budget and Worldwide total collections? If 
we call any industry it will display industry,budget and wordwide total

delimiter %%
create procedure Worldwidetotalcollections(
in Ind varchar(30) )
begin
select industry, Budget_In_Crores, Worldwide_Collection_in_Crores from box_office where industry = Ind
order by Worldwide_Collection_in_Crores desc;

end %%

call Worldwidetotalcollections ('bollywood');

# 94 Calculate YoY% Budget growth?

select *, round((total_budget - previous_budget)/previous_budget * 100, 2) YOY from
(select *, lag(Total_budget) over(order by Yr desc) as previous_budget
from (Select Year(rel_date) Yr, sum(budget_in_crores) Total_budget
from Box_office group by Year(rel_date) )a)b;

#95 Calculate YoY% Worldwide total collelctions growth?
with cte as (select Year(Rel_date) Yr, round(sum(worldwide_collection_in_crores),2)Total_worldwide_collection from box_office
group by Year(Rel_date)),
Cte1 as (select Yr, total_worldwide_collection, lag(total_worldwide_collection) over(order by Yr desc) PY from cte),
cte2 as (select Yr, total_worldwide_collection, round((total_worldwide_collection - PY)/PY*100,2) as YOY  from cte1)
select * from cte2;

#96 Calculate YoY% Indian Gross colelctions growth?
with Cte as(select year(rel_date) yr, Round(Sum(India_Gross_Collection_in_Crores),2) as India_gross_collection from  box_office
group by yr),
cte1 as (select yr, India_gross_collection, lag(India_gross_collection) over(order by yr desc) PY from cte),
Cte2 as (select Yr, India_gross_collection, PY, round( (India_gross_collection - PY)/PY*100,2) as YOY from Cte1)
select * from cte2;






