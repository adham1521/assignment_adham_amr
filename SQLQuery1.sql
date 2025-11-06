create database Project_Management_System


create table [user](
[user_id] int primary key identity(1,1) ,
[user_name] nvarchar(max) ,
user_password nvarchar(max),
user_email nvarchar(max),
user_role nvarchar(max) check(user_role in ('Manager','Developer'))
)
go 
drop table [user]


create table project(

project_id int primary key  identity(1,1),
project_name nvarchar(max),
project_description nvarchar(max),
[start_date] nvarchar(max),
[end_date] nvarchar(max),
)
go

drop table project

create table task (

task_id int primary key identity(1,1),
project_id int references project(project_id),
[user_id] int references [user]([user_id]),
tittle nvarchar(max),
[status] nvarchar(max) check([status] in('todo','inprogress','Testing','done')),
due_date nvarchar(max),
)

drop table task


insert into [user] values ('adham','123','aamr@gmail.com','Manager'),('marowan','123','aamssr@gmail.com','Developer')
INSERT into  project values('ui system','make tyhis in simple way ','20-10-2025','20-11-2025')
insert into task values(1,1,'wireframe','todo','20-12-2026')
insert into task values (4,3,'ui','todo','20-10-206')
select*from [user]
select*from project
select*from task

insert into [user] values ('yousef','123','yy@gmail.com','Developer')