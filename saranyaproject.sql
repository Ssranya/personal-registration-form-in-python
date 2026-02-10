show databases;
create database peri_institute;
use peri_institute;
create table dept(
id int primary key auto_increment,
name varchar(100)
);
select * from dept;
insert into  dept values(1,"cse"),(2,"ece"),(3,"eee"),(4,"mech"),(5,"civil");
select * from dept;
create table teacher(
id int primary key auto_increment,
name varchar(50),
age bigint,
phoneno bigint,
address varchar(60),
email_id varchar(100),
dept bigint
);
select * from teacher;
insert into teacher values(1,"swetha",25,9012387120,"no 98 porur,chennai","swetha78@gmail.com",1),(2,"divya",30,8012045210,"no 12 madurantakam,chengalpattu","divya1@gmail.com",3),(3,"priya",24,7012309120,"gst road theni","priya90@gmail.com",2),
(4,"vijay",36,6012305641,"main road pallavaram,chennai","vijaynarayanan12@gmail.com",4),(5,"sumathi",31,9056120145,"no gst road,muduchur,chennai","sumathi9@gmail.com",5);
select * from teacher;
create table student(
id int primary key auto_increment,
name varchar(40),
location varchar(50),
phoneno bigint,
dept bigint
);
select * from student;
insert into student values(1,"varshini","chengalpattu",9012654106,4),(2,"sanjay","coimbatore",8071891950,5),
(3,"soumiya","trichy",7017053109,1),(4,"thrisha","salem",8034901950,3),(5,"selvi","dindigul",9271896750,2),
(6,"nithya","kanchipuram",7045072190,1),(7,"vishva","namakkal",9712891950,4),(8,"madesh","karur",90782102102,3),
(9,"ashok","perambalur",6075108201,5),(10,"kaviya","madurai",7076510971,2);
select * from student;
update student set name="logi" where id=10;
select * from dept order by(case "dept" when 3 then 1,when 5 then 2,when 1 then 3,else 10 end);
select id,teacher.name,dept.name from teacher join dept on teacher.dept=dept.id order by teacher.id;
select * from teacher;
select * from student;
select * from dept;
select count(id) total from teacher;
select count(id) total from student;
select count(id) total from dept;
select name,char_length(name)from student;
alter table student add column dob date;
select * from student;
update student set dob="2004-02-08" where name="sanjay";
update student set dob="2006-05-10" where name="varshini";
update student set dob="2001-10-03" where name="soumiya";
update student set dob="2004-07-06" where name="thrisha";
update student set dob="2007-08-05" where name="selvi";
update student set dob="2002-11-19" where name="nithya";
update student set dob="2004-06-02" where name="vishva";
update student set dob="2001-12-23" where name="madesh";
update student set dob="2003-03-25" where name="ashok";
update student set dob="2004-06-28" where name="logi";
select * from student;
alter table student rename column dob to dateofbirth;
insert into student values(11,"kiruthika","chennai",8041709012,1,"2005-09-24");
delete from student where name="kiruthika";
select * from teacher order by id desc limit 5;
select * from teacher where address="gst road theni";
select name from teacher where age>=31;
select name from student where dateofbirth="2007-08-05";
select * from student where name like "s%";
select * from student where name like "%k";
select * from student where name like "v%i"; 
select * from student where location in ("chennai","chengalpattu");
select student.id,dept.id, student.name from student left join dept on student.id=dept.id;
select min(age) from teacher;
select max(age) from teacher;
select avg(age) from teacher;
select * from student where id between 4 and 9;
select * from student where location in('karur','perambalur','chennai');
select * from student;
select * from student where id not in ( 2,7,10);
select id from teacher union select id from student order by id;
select count (id) ,address from teacher group by address having count(id)>4;
select id,dept,name from dept join teacher on dept.id=teacher.id;
select dept.id,dept.name,teacher.name,teacher.address from dept left join teacher on dept.id=teacher.id order by dept.id;
select student.id,student.location,student.phoneno from teacher right join student on teacher.id=student.id order by teacher.id;
select * from student;
select * from teacher natural join student;
select * from dept inner join teacher on dept.id=teacher.id;
select * from teacher right outer join student on student.id=teacher.id;
select * from dept left outer join teacher on dept.id=teacher.dept;
select * from dept join teacher;
select avg(age) from teacher;









	



















																								








