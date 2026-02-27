create database demo1
use demo1
create table student(regid int,name varchar(20),age int,dob date,phone varchar(12), parentsname varchar(20))
select*from student
-- drop table student(comments)
-- drop database demo1
alter table student change regid rollno int(we can give rename for change keyword)
alter table student add column emailid varchar(20)
alter table student drop column emailid 
insert into student(rollno,name,age,dob,phone) values(101,"abi",21,"2004-10-23","865446656"),(102,"jas",19,"2006-12-23","865433591"),(103,"aruna",20,"2009-11-29","8654212356")
insert into student values(104,"sandy",15,"2008-05-16","6741456788","varun")
update student set parentsname="akhil" where rollno=103
update student set parentsname="mohanraj" where rollno=101
update student set parentsname="revathi" where rollno=102
delete from student where rollno=103
truncate table student
create table employees(eid int,ename varchar(20),age int,dob date,phonenumber varchar(20),salary int)
insert into employees values(101,"abi",20,"2004-10-23","674456227",20000)
insert into employees values(102,"jas",19,"2006-12-23","674456897367",30000),(103,"revathi",40,"2009-09-28","67478655497367",60000),(104,"aruna",22,"2002-12-28","67496447367",70000),(105,"devi",23,"2003-12-17","6755589367",10000),(106,"sri",24,"2001-12-01","67455547367",25000),(107,"hari",21,"2003-07-23","674369028227",50000)
select*from employees
select eid,ename from employees
select*from employees limit 3
select*from employees where eid>103
select*from employees where eid in(101,102,103)
select*from employees where salary=20000 and eid=101(&&)
select*from employees where salary=10000 or eid=101(||)
select*from employees where not salary=10000 or eid=101(!)
select*from employees where not (salary=10000 or eid=101)
select*from employees where salary between 50000 and 70000
select*from employees where ename like"%a"
select*from employees where ename like"r__a%"
select distinct*from employees 
select distinct salary from employees 
select count(*) from employees 
select count(ename) from employees 
select sum(salary) as total from employees 
select max(salary)  from employees
select min(salary)  from employees  
select max(salary)  from employees 
select avg(salary)  from employees 
select *from employees order by salary desc
select distinct salary,ename from employees 
select count(eid) as temp,salary from employees group by salary
select count(eid) as temp,salary from employees group by salary having  temp=1
select count(eid) as temp,salary from employees where ename like"a%" group by salary having temp=1
create table salary1(sid int primary key,srange int)
create table dept1(did int primary key,dname varchar(20))
create table emp(regid int primary key,ename varchar(20),sid int,deptid int,FOREIGN KEY int(sid) REFERENCES salary1(sid),FOREIGN KEY (deptid) REFERENCES dept1(did))
create table empdetails(sno int primary key,regid ,ename varchar(20),phoneno varchar(20),age int,place varchar(20),FOREIGN KEY(regid) REFERENCES emp(regid))
insert into salary1 values(1,50000),(2,60000)
insert into salary1 values(3,35000),(4,70000),(5,30000),(6,65000),(7,20000)
insert into dept1 values(11,"Tester"),(12,"Hr")
insert into dept1 values(13,"Sales"),(14,"Finance"),(15,"webdeveloper"),(16,"frontend developer"),(17,"software developer")
insert into emp values(101,"abiidjdj@gmail.com",1,11)(1>sid,11>deptid)
insert into emp values(102,"hgfvwgdj@gmail.com",2,12)
update emp set ename="Jas" where regid=101
update emp set ename="Pranav" where regid=102
insert into emp values(103,"Hari",3,13)
insert into emp values(104,"Ajay",4,14),(105,"Banu",5,15),(106,"Varsha",6,16),(107,"Akil",7,17)
select*from empdetails
insert into empdetails values(22,102,"Pranav","56663787",34,"Chennai")
insert into empdetails values(23,103,"Krishna","82397666477",28,"Bangalore"),(24,104,"Ajay","9896543357",38,"Mangalore"),(25,105,"Banu","143357889",29,"Madurai"),(26,106,"Prakash","7653680012",24,"Coimbatore"),(27,107,"Karthick","6444337899",40,"ooty")
select e.regid,e.ename,em.phoneno,em.age,em.place from emp as e left join empdetails as em on e.regid=em.regid
select*from emp where sid =all(select sid from salary1 where srange=50000)
select sid,(select max(srange) from salary1) as maxsalary from salary1