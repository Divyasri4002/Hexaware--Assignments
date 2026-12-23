create database TMS_PracticeDB;
go
use TMS_Training_DB;
go
create table Learner(
Learner_ID int primary key,
Learner_Name varchar(50) not null,
Email varchar(100) unique,
Age int check(Age>18),
City varchar(50));

insert into Learner values
(101, 'Arun', 'arun@gmail.com', 22, 'Jodhpur'),
(102, 'Gopi', 'gopi@gmail.com', 21, 'Karur'),
(103, 'Ajay', 'ajay@gmail.com', 27, 'Jodhpur'),
(104, 'Priya', 'priya@gmail.com', 24, 'Trichy'),
(105, 'Anand', 'anand@gmail.com', 29, 'Salem');

select * from learner;

select Learner_Name, City from learner;

select * from learner where city='Jodhpur';
select * from learner where age>25;
select * from learner where Learner_Name like 'A%';

update learner set city='Chennai' where Learner_ID=102;
update learner set age=23 where Learner_ID=101;
delete from Learner where Learner_ID=105;

truncate table Leaner;
drop table Learner;