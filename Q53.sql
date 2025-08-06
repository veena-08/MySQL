use MyDatabase;

create table if not exists Customers(
id int,
name varchar(50),
constraint pk Primary Key (id) 
);

create table if not exists Orders(
id int,
customerId int,
constraint pk Primary Key (id),
constraint fk Foreign Key (customerId) REFERENCES Customers(id)
);

insert into Customers(id,name) values (1,'Joe');
insert into Customers(id,name) values (2,'Henry');
insert into Customers(id,name) values (3,'Sam');
insert into Customers(id,name) values (4,'Max');


insert into Orders(id,customerId) values (1,3);
insert into Orders(id,customerId) values (2,1);

Select C.name as Customers from Customers C
right join Orders O on C.id = O.customerId;

Select C.name as Customers from Customers C
where C.id not in (select distinct customerId from Orders)
 

