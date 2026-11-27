create database netflix;
use netflix;

create table users( user_id int primary key,name varchar(50) not null, email varchar(100) unique,
country varchar(50),signup_date date);
INSERT INTO Users (user_id, name, email, country, signup_date) VALUES
(1,'Rahul Sharma','rahul@gmail.com','India','2023-01-12'),
(2,'Priya Singh','priya@gmail.com','India','2023-02-10'),
(3,'John Miller','john@gmail.com','USA','2023-03-15'),
(4,'Aman Gupta','aman@gmail.com','India','2023-04-20'),
(5,'Emily Clark','emily@gmail.com','UK','2023-05-01'),
(6,'Rohit Verma','rohit@gmail.com','India','2023-06-12'),
(7,'Sophia Lee','sophia@gmail.com','Singapore','2023-07-14'),
(8,'Arjun Mehta','arjun@gmail.com','India','2023-08-02'),
(9,'David Brown','david@gmail.com','Canada','2023-09-09'),
(10,'Neha Kapoor','neha@gmail.com','India','2023-10-22');

create table subscription(sub_id int primary key,user_id int,plan_type varchar(20),price decimal(6,2),
start_date date, end_date date , constraint user_key foreign key (user_id) references users(user_id)
 on update cascade on delete cascade);
 INSERT INTO Subscription (sub_id, user_id, plan_type, price, start_date, end_date) VALUES
(1,1,'Basic',199,'2023-01-12','2023-02-12'),
(2,2,'Premium',499,'2023-02-10','2023-03-10'),
(3,3,'Standard',299,'2023-03-15','2023-04-15'),
(4,4,'Premium',499,'2023-04-20','2023-05-20'),
(5,5,'Basic',199,'2023-05-01','2023-06-01'),
(6,6,'Standard',299,'2023-06-12','2023-07-12'),
(7,7,'Premium',499,'2023-07-14','2023-08-14'),
(8,8,'Basic',199,'2023-08-02','2023-09-02'),
(9,9,'Standard',299,'2023-09-09','2023-10-09'),
(10,10,'Premium',499,'2023-10-22','2023-11-22');

create table movies(movie_id int primary key, title varchar(100),genre varchar(50),release_year int,
duration int);
INSERT INTO Movies (movie_id, title, genre, release_year, duration) VALUES
(1,'The Last Kingdom','Action',2022,130),
(2,'Love Forever','Romance',2021,110),
(3,'Space Mission','Sci-Fi',2023,140),
(4,'Haunted Night','Horror',2020,95),
(5,'The Detective','Thriller',2022,125),
(6,'Comedy House','Comedy',2019,100),
(7,'Future World','Sci-Fi',2024,135),
(8,'Family Trip','Drama',2021,115),
(9,'War Zone','Action',2023,145),
(10,'Mystery Lake','Thriller',2020,120);
create table watch_history(watch_id int primary key,user_id int, movie_id int, watch_date date,
watch_time int, constraint u_key foreign key (user_id) references users(user_id),constraint
m_key foreign key(movie_id) references movies(movie_id) on update cascade on delete cascade);
INSERT INTO Watch_History (watch_id, user_id, movie_id, watch_date, watch_time) VALUES
(1,1,3,'2024-01-10',120),
(2,2,1,'2024-01-12',130),
(3,3,5,'2024-01-14',100),
(4,4,2,'2024-01-16',90),
(5,5,4,'2024-01-18',80),
(6,6,3,'2024-01-19',110),
(7,7,7,'2024-01-20',135),
(8,8,9,'2024-01-22',140),
(9,9,6,'2024-01-23',95),
(10,10,10,'2024-01-25',120),
(11,1,5,'2024-02-01',110),
(12,2,3,'2024-02-03',125),
(13,4,7,'2024-02-04',130),
(14,6,9,'2024-02-05',140),
(15,8,1,'2024-02-06',120);

create table ratings(rating_id int primary key, user_id int, movie_id int, rating int, review_date date,
constraint check_rate check(rating between 1 and 5),constraint ui_key foreign key (user_id) references
users(user_id),constraint mo_key foreign key(movie_id) references movies(movie_id) on update cascade on delete cascade);
INSERT INTO Ratings (rating_id, user_id, movie_id, rating, review_date) VALUES
(1,1,3,5,'2024-01-11'),
(2,2,1,4,'2024-01-12'),
(3,3,5,4,'2024-01-15'),
(4,4,2,3,'2024-01-17'),
(5,5,4,5,'2024-01-19'),
(6,6,3,4,'2024-01-20'),
(7,7,7,5,'2024-01-21'),
(8,8,9,4,'2024-01-22'),
(9,9,6,3,'2024-01-23'),
(10,10,10,5,'2024-01-26');

#show users who have a premium plan 
select  u.user_id,name,email,s.plan_type from users u join subscription s on u.user_id=s.user_id where plan_type="Premium";

#count users per country
select country,count(*) as total_users from users group by country;

# find total revenue from subscriptions
select sum(price) as total_revenue from subscription;

#show the top 5 most watched movies
select title,count(w.watch_id) as movie_count from movies m join watch_history w on m.movie_id=w.movie_id
group by m.movie_id,m.title
order by movie_count desc limit 5;

#display user name,movies title and watch date
select name,title,watch_date from users u join watch_history w on u.user_id=w.user_id
join movies m on w.movie_id=m.movie_id order by watch_date; 

#find the average rating for each movie
select title,round(avg(rating)) as rating from movies m join ratings r on m.movie_id=r.movie_id 
group by title,rating;

# find movies with a rating higher than the average rating
select title,round(avg(rating)) as higher_rating from movies m join ratings r on m.movie_id=r.movie_id
group by title, rating having higher_rating>(select avg(rating) from ratings);
# rank movies based on average rating
select title,avg_rating,rank()over(order by avg_rating desc) as rank_no from
(select title,round(avg(rating)) as avg_rating from movies m join ratings r on m.movie_id=r.movie_id
group by title,rating) as movie_ratings;
