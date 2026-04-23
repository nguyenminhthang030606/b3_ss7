create database marketing_db;
use marketing_db;

create table students (
    student_id int primary key auto_increment,
    student_name varchar(100),
    email varchar(100)
);

create table payments (
    payment_id int primary key auto_increment,
    student_id int,
    amount decimal(15,2),
    payment_date date,
    foreign key (student_id) references students(student_id)
);

insert into students (student_name, email) values
('an', 'an@gmail.com'),
('binh', 'binh@gmail.com'),
('cuong', 'cuong@gmail.com'),
('dung', 'dung@gmail.com'),
('em', 'em@gmail.com');

insert into payments (student_id, amount, payment_date) values
(1, 5000000, '2024-03-01'),
(2, 3000000, '2023-05-01'),
(3, 7000000, '2024-07-01'),
(5, 9000000, '2025-01-01');

select s.email
from students s
where not exists (
    select 1
    from payments p
    where p.student_id = s.student_id
      and p.payment_date >= '2024-01-01'
      and p.payment_date < '2025-01-01'
);