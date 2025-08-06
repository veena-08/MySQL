use MyDatabase;

create table if not exists Customer (
id int,
name varchar(50),
referee_id int
);

insert into Customer(id,name) values (1,'Will');
insert into Customer(id,name) values (2,'Jane');
insert into Customer(id,name,referee_id) values (3,'Alex', 2);
insert into Customer(id,name) values (4,'Bill');
insert into Customer(id,name,referee_id) values (5,'Zack',1);
insert into Customer(id,name,referee_id) values (6,'Mark',2);

Select name from Customer
where  isnull(referee_id) =1 or referee_id !=2
