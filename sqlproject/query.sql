create database projects;
use project;
create table customer(customer_id int primary key,full_name varchar(40) not null,email varchar(100) not null,phone varchar(20) ,city varchar(50) not null,username varchar(50) unique not null,comments varchar(100) not null);
select * from customer;
create table customer_backup as
select * from customer;
select * from customer_backup;
set sql_safe_updates=0;


update customer_backup set full_name=upper(full_name);
update customer_backup set city=lower(city),email=lower(email),username=lower(username);
update customer_backup set full_name = trim(full_name),city = trim(city),email=trim(email);
update customer_backup set phone=replace(trim(phone),'-','');
update customer_backup set phone = replace(phone, ' ','');
select full_name,count(phone) as total from customer_backup group by full_name;
select full_name,count(*) as total from customer_backup group by full_name;


select upper(trim(full_name)) from customer_backup;
select lower(trim(full_name)) from customer_backup;
select upper(trim(city)) from customer_backup;


update customers_backup
set 
full_name = upper(trim(full_name)),
email = lower(trim(email)),
city = upper(trim(city)),
username = trim(username),
comments = trim(comments)
where customer_id>0;

select * from customer_backup
where email not like '%@%.%';

select email,count(*) as total from customer_backup
group by email
having count(*)>1;

select * from customer_backup
where length(phone)=10;

