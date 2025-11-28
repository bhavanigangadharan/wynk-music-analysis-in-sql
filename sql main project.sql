create database spotify;
use spotify;
drop table spotify_users;
create table spotify_users(
user_id INT PRIMARY KEY,
 gender VARCHAR(10),
 age INT,
 country VARCHAR(5),
 subscription_type VARCHAR(20),
 listening_time INT,
 songs_played_per_day INT,
 skip_rate FLOAT,
 device_type VARCHAR(20),
 ads_listened_per_week INT,
 offline_listening INT,
 is_churned INT,
 FOREIGN KEY (subscription_type) REFERENCES subscription_cost(subscription_type)
);
create table subscription_cost(subscription_type varchar(20) primary key,monthly_cost decimal(5,2));
insert into subscription_cost values ('free',0),
('student',4.99),('family',14.99),('premium',9.99);
select * from spotify_users;
-- top 5 countries with most churned users 
select country ,count(*) as churned_users
from spotify_users
where is_churned = 1
group by country
order by churned_users desc
limit 5;
-- find users above age 40 with premium subscription 
select *
from  spotify_users
where age > 40 and subscription_type = 'premium';
-- find churn rate by subscription 
select subscription_type ,
round(sum(is_churned) * 100.0 / count(*),2) as churn_rate_percentage
from spotify_users
group by subscription_type;
-- find top 5 users with highest skip rate 
select *
from spotify_users
order by skip_rate desc
limit 5;
-- find users who play more songs than average daily songs 
select *
from spotify_users
where songs_played_per_day > (select avg(songs_played_per_day)
from spotify_users);
-- find average listening time per subscription cost 
select sc.subscription_type,sc.monthly_cost,round(avg(su.listening_time),2) as avg_listeing_time
from spotify_users su
join subscription_cost sc on su.subscription_type = sc.subscription_type
group by sc.subscription_type ,sc.monthly_cost;