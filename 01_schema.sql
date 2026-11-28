
-- Academy Business Analytics
-- Database Schema

create table students ( 
id integer primary key,
first_name varchar(40),
last_name varchar(50),
email varchar(60),
enrollmet_date date 
);

create table courses(
id int primary key,
title varchar(55),
description text,
difficalty_level varchar(20),
created_at date
);

create table quizzes(
id int primary key,
course_id int,
foreign key(course_id) references courses(id),
total_questions int,
pass_score int
);

create table quizzes(
id int primary key,
course_id int,
foreign key(course_id) references courses(id),
total_questions int,
pass_score int
);

create table quiz_results(
id int primary key,
quiz_id int,
foreign key (quiz_id) references quizzes(id),
student_id int,
foreign key(student_id) references students(id),
score int,
taken_at timestamp
);

create table payments(
id int primary key,
student_id int,
foreign key(student_id) references students(id),
amount numeric(14,2),
payment_date timestamp,
coupon_code varchar(40)
);
