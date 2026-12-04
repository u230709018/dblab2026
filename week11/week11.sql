select * from denormalized;

load data
infile "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\denormalized.csv"

into table denormalized
columns terminated by ';';

show variables like "secure_file_priv";

select * from denormalized;

select distinct movie_id, title, ranking, rating, year, votes, duration, oscars, budget
from denormalized;

insert into movies
select distinct movie_id, title, ranking, rating, year, votes, duration, oscars, budget
from denormalized;

select * from movies;
