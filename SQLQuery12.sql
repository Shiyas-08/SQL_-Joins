create database LibraryDB;
use LibraryDB;



create table Authors(
AuthId int primary key,
AuthName varchar(15),
country varchar(15)
);

create table Publisher(
publiId int primary key ,
PubliName varchar(29),
City varchar(15)
);


create table Bokks(
BookId int primary key ,
Title varchar(30),
price int check(price>0),
AuthorId int,
publiId int ,
foreign key (AuthorId)
references Authors(AuthId)
on delete cascade
on update cascade,

foreign key (publiId) references Publisher(publiId)
on delete cascade
on update cascade


);

INSERT INTO Authors VALUES
(1, 'APJ Abdul Kalam', 'India'),
(2, 'Chetan Bhagat', 'India');

INSERT INTO Publisher VALUES
(1, 'Penguin', 'Delhi'),
(2, 'HarperCollins', 'Mumbai');

INSERT INTO Bokks VALUES
(101, 'Wings of Fire', 500, 1, 1),
(102, 'Half Girlfriend', 300, 2, 2);


select *from Bokks

select b.Title ,a.AuthName,p.PubliName
from Bokks b
inner join Authors a on a.AuthId=b.AuthorId
inner join Publisher p on b.publiId=p.publiId;

select b.Title ,a.AuthName,p.PubliName
from Bokks b
left join Authors a on a.AuthId=b.AuthorId
left join Publisher p on b.publiId=p.publiId;

select b.Title ,a.AuthName,p.PubliName
from Bokks b
right join Authors a on a.AuthId=b.AuthorId
right join Publisher p on b.publiId=p.publiId;

delete from Authors WHERE AuthId=1;

select AuthName as Name from Authors
union 
select PubliName from Publisher;

select AuthName as Name from Authors
union all
select PubliName from Publisher;