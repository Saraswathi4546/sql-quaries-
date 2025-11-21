create database basics

drop table student

--============================= create table ====================================

create table student(id int, sname varchar(30), marks int,phoneno bigint)

insert into student(id, sname,marks,phoneno)
values(1,'Anusha', 45, 909932989),
(2,'ramya',56,98934567),
(3,'priya',78,91234596907);

select * from student

alter table student add dept varchar(30);

update  student set dept= case
          when id=1 then 'cse'
		  when id=2 then 'mech'
		 else 'ece' end;

update student set sname='manmitha'
where id=1;

--==================================== create another table ===================================
 create table bank(bid int , bname varchar(30), branch varchar(40))

 insert into bank(bid, bname, branch)
 values(1, 'SBI', 'Ammerpet'),
 (2,'Canara', 'siddipet'),
 (3,'Andhra bank', 'uppal');

 select * from bank

 ---================================== Joins ====================================================================

 select sname, bname, phoneno  from student 
 inner join bank on student.id=bank.bid;

 select * from student 
cross join bank;

--===================================== ORDER BY ==============================================================

select * from student 
order by id desc;

select * from bank
order by branch desc;

--============================== Aggregate Function -===================================

select  count(marks) as count,min(marks) as min_marks, max(marks) as max_marks, avg(marks) as avg_marks, sum(marks) as total_marks from student 

--================================== Group By ====================================================

insert into student (id, sname, marks, phoneno, dept)
values (4,'priya', 32, 9999999999, 'EEE'),
(5,'Reshma',40,9235678,'Civil'),
(6,'ramya', 70,348998879, 'cse');

 select * from student

 select sname ,sum(marks)as total  from student
 group by sname;

  select dept ,sum(marks)as total  from student
 group by dept; 

 --===================================== Distinct =================================================

 select distinct sname from student  ---- it will not allow dublicate values 

 --============================== operators =========================================

 select * from student 
 where marks between 50  and  70;

 select * from student 
 where sname='priya' or dept='Civil';    --atleast 1 cond is true it execute 

  select * from student 
 where sname='priya' and dept='Civil';    -- if both conditions are true then it execute 


 ---============================== ***  KEY CONSTAINTS *** ==================================================

 create table customer(cid int identity(1,1) primary key , name varchar(30) not null, address varchar(40) not null);

 insert into customer( name, address)
 values('naresh','hyderabad'),
     ('john', 'siddipet'),
	 ('hemanth','nalgonda'),
	 ('poojitha', 'gajwel');

	 select * from customer

	 select * from orders

 create table orders(oid int identity(10,1) primary key, 
            oname varchar(30) not null, order_num int foreign key references customer(cid))


			insert into orders(oname, order_num)
			values('jeans', 1),
			('tops',2),
			('jewallery', 1),  --//===== order_num should be only the value in the first table i.e customer cid values 
			('mobile', 4),      --//  if not the values we enter other then cid clumn then it will not accept the values 
			('lappy',1),
			('bag', 3);